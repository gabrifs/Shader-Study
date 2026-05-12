using System.Collections;
using System.Collections.Generic;
using UnityEngine;

public class GeometryScript : MonoBehaviour
{
    [SerializeField] private Material material;

    private Vector3[] points;
    private ComputeBuffer buffer;

    void Start()
    {
        points = new Vector3[1];
        buffer = new ComputeBuffer(points.Length, 12);

        points[0] = Vector3.zero;

        buffer.SetData(points);
        material.SetBuffer("buffer", buffer);
    }

    private void OnRenderObject()
    {
        material.SetPass(0);
        Graphics.DrawProceduralNow(MeshTopology.Triangles, 4, 1);
    }

    private void OnDestroy()
    {
        buffer.Dispose();
    }
}
