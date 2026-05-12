using System.Collections;
using System.Collections.Generic;
using UnityEngine;

public class Grass : MonoBehaviour
{
    [Range(1, 1000)]
    [SerializeField] private int amount;
    [Range(0, 100)]
    [SerializeField] private float grassRange;
    [SerializeField] private Material material;

    private Vector3[] points;
    private ComputeBuffer buffer;

    void Start()
    {
        points = new Vector3[amount];

        // We set the stride value as 12 because we're storing Vector3(Float3) values
        buffer = new ComputeBuffer(amount, 12);

        for (int i = 0; i < amount; i++)
        {
            points[i] = new Vector3(Random.Range(-grassRange, grassRange), 0, Random.Range(-grassRange, grassRange));
        }

        buffer.SetData(points);
        material.SetBuffer("buffer", buffer);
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
}
