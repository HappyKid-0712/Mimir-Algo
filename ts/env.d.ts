// 轻量级 Node 标准输入输出类型声明（无需装庞大的 node_modules 即可享受零报错代码提示）
declare module "node:fs" {
  export function readFileSync(path: number | string, encoding: "utf8" | "utf-8"): string;
  export function readFileSync(path: number | string): Uint8Array;
}
declare module "fs" {
  export * from "node:fs";
}
declare const process: {
  stdin: { fd: number };
  stdout: { write(str: string): boolean };
  stderr: { write(str: string): boolean };
  argv: string[];
  exit(code?: number): never;
};
