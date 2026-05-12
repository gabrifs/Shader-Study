using System.Collections;
using System.Collections.Generic;
using UnityEngine;

public class BufferScript : MonoBehaviour
{
    [SerializeField] private Material material;
    [SerializeField] private Vector3 firstVertex = new Vector3(0, 0, 0);

    private Vector3[] vertices;
    private ComputeBuffer buffer;

    void Start()
    {
        vertices = new Vector3[6];
        buffer = new ComputeBuffer(vertices.Length, 12);

        // Drawing the first triangle for our quad
        vertices[0] = firstVertex;
        vertices[1] = new Vector3(0, 0, 1);
        vertices[2] = new Vector3(1, 0, 0);

        // Drawing the second triangle for our quad
        vertices[3] = new Vector3(1, 0, 0);
        vertices[4] = new Vector3(0, 0, 1);
        vertices[5] = new Vector3(1, 0, 1);

        // Important: The order that we set those vertices WILL affect the direction that our quad is facing

        buffer.SetData(vertices);
        material.SetBuffer("buffer", buffer); // "buffer" is the variable name inside our Shader script
    }

    private void OnRenderObject()
    {
        material.SetPass(0);
        Graphics.DrawProceduralNow(MeshTopology.Triangles, vertices.Length, 1);
    }

    // Always remember to dispose buffers, both on application end and real-time, if necessary
    private void OnDestroy()
    {
        Debug.Log("Disposing Buffer");
        buffer.Dispose();
    }
}
