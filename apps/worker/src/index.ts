export type WorkerHealth = { service: "worker"; status: "ready" };

export function getWorkerHealth(): WorkerHealth {
  return { service: "worker", status: "ready" };
}

if (process.env.NODE_ENV !== "test") {
  console.log(JSON.stringify(getWorkerHealth()));
}
