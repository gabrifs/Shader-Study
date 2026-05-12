using System.Collections;
using System.Collections.Generic;
using UnityEngine;

public class TrailShaderScript : MonoBehaviour
{
    [SerializeField] private int pointsCount = 16;
    [Range(0, 10)]
    [SerializeField] private float velocity = 0.1f;
    [SerializeField] private Material material;
    [SerializeField] private ComputeShader compute;

    private int kernel;
    private ComputeBuffer buffer;
    private Vector3[] points;

    void Start()
    {
        points = new Vector3[pointsCount];
        buffer = new ComputeBuffer(pointsCount, 12);

        for(int i = 0; i < pointsCount; i++)
        {
            points[i] = Vector3.zero;
        }

        buffer.SetData(points);
        material.SetBuffer("buffer", buffer);

        // Here we setup our Kernel to find our Move function on our Compute Shader and apply to it
        kernel = compute.FindKernel("Move");
        compute.SetBuffer(kernel, "buffer", buffer);
    }

    private void OnRenderObject()
    {
        material.SetPass(0);
        Graphics.DrawProceduralNow(MeshTopology.Points, buffer.count, 1);
    }

    private void OnDestroy()
    {
        buffer.Dispose();
    }

    void Update()
    {
        compute.SetFloat("velocity", velocity);
        compute.SetVector("position", transform.position);

        // Here we tell the compute shader to run our Move method by providing our Kernel,
        // then providing our X, Y and Z Threads
        // Note that the X Thread is our buffer.count / 16, 
        // That's because we've setted up the Move function to use 16 Threads on X
        compute.Dispatch(kernel, buffer.count / 16, 1, 1);
    }
}
