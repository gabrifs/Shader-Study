using System.Collections;
using System.Collections.Generic;
using UnityEngine;

public class RocketLeagueGrass_Script : MonoBehaviour
{
    public struct Point
    {
        public Vector3 pos;
        public Vector3 dir;
    };

    [SerializeField] private int pointsCount;
    [SerializeField] private float pointsOffset;
    [SerializeField] private Material material;
    [SerializeField] private Transform lightPosition;

    Point[] points;
    ComputeBuffer buffer;

    private void Awake()
    {
        QualitySettings.vSyncCount = 0;
        Application.targetFrameRate = 60;
    }

    void Start()
    {
        points = new Point[pointsCount];
        buffer = new ComputeBuffer(pointsCount, 24);

        // Here we distribute half of the points in the X axis with their offset distance
        for(int i = 0; i < pointsCount / 2; i++)
        {
            points[i].pos = new Vector3(i * pointsOffset, 0, 0);
            points[i].dir = new Vector3(0, 0, 1);
        }

        // Here we distribute the remaining half of the points in the Z axis with their offset distance
        for (int i = 0; i < pointsCount / 2; i++)
        {
            points[i + pointsCount / 2].pos = new Vector3(0, 0, i * pointsOffset);
            points[i + pointsCount / 2].dir = new Vector3(1, 0, 0);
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

    void Update()
    {
        material.SetVector("lightPos", lightPosition.transform.position);
    }
}
