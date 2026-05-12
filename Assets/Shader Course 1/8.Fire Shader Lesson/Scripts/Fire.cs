using System.Collections;
using System.Collections.Generic;
using UnityEngine;

public class Fire : MonoBehaviour
{
    [SerializeField] private ComputeShader compute;
    [Range(1f, 50f)]
    [SerializeField] private int amount;
    [SerializeField] private float velocity = 1f;
    [Range(0.1f, 10f)]
    [SerializeField] private float radius = 1f;
    [Range(0.1f, 3f)]
    [SerializeField] private float maxHeight = 3f;
    [SerializeField] private Material material;

    private Vector3[] points;
    private int kernel;
    private ComputeBuffer buffer;

    void Start()
    {
        points = new Vector3[amount];
        buffer = new ComputeBuffer(amount, 12);

        for (int i = 0; i < amount; i++)
        {
            // Here we'll create the points on a circular manner

            float x = transform.position.x + Random.Range(0, 360);
            // Mathf.Cos needs a radian value so we use Mathf.Deg2Rad to convert our "x" degrees into a radian value
            x = Mathf.Cos(x * Mathf.Deg2Rad); 

            float z = transform.position.z + Random.Range(0, 360);
            z = Mathf.Cos(z * Mathf.Deg2Rad);

            points[i] = new Vector3(x, transform.position.y, z);
        }

        buffer.SetData(points);
        material.SetBuffer("buffer", buffer);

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

    private void Update()
    {
        compute.SetFloat("velocity", velocity);
        compute.SetFloat("radius", radius);
        compute.SetFloat("maxHeight", (transform.position.y + maxHeight));
        compute.SetVector("position", transform.position);

        compute.Dispatch(kernel, buffer.count / 16, 1, 1);
    }
}
