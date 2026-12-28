Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.76.78.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798445858;
	b=GpLnxaqAAiH09xOnZZGFq9GIAlwBIzJfdhEY8eIUeizoxzhTA0FsHx4zlT2wz9dP1Eni
	 BW6Jl83GrZltBzrc1WupYelD/iLbupnmliv97DUNhKIjX9t3eb3KU51+rS0tL9ThqX9rS
	 Rqpfh+Alb62RruoAf5wcaRJIQ4QsK1WAuUxNc5yZ3EtYMIHzCyM+hskDfqKDI7pgvMKQY
	 46wZdVNYPvgkVK4iESnNUVmBIO96VMxrGQIiPg4bEEFJmIh7LBo3GXgrP2kLlDuS1KsTJ
	 dRwBzniY83S4HxOKh6uPdD/BXZH5geV/EdnPyqqfZKXv7cPIR3UgS/pxGVElt0EBgHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798445858;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=DPWNarY50fhFK12b5mMTW3+hRnV4eBZ19Ny1Pdp/G18=;
	b=o76neq3uNJgqHbZajAmKxtXM9+69C+CAjYjHAt2Zh9lFfXNOp++ZjQn14rggAsIWZoPB
	 jra97qePEmSbJbfTOaLF9LqoIfdAbUdtY/cgtTVDE7feuRjaFwr9LEaUCeZCjDK+OAo7Y
	 7ASFq8H7O2N2g8mwc0ARgxLZHrXUSAxAxW8GYGtFqT/9K9fPLGsvh75ZbyYaeAJjdIEmg
	 BgDWmqQVdwINt51GdXvuH2McQ7h+7Ms5K+vSs0lkj397zYe/NgdhZ61NmJX5LECDi5Ryf
	 l9Dd9Ppy0/KU6vDIJyBaWhixdFebAKNDLaZCR9uEfVfuAcucgFaH3YVur7lNHlJvknA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ncti-gba.cn;
	spf=pass smtp.mailfrom=ncti-gba.cn;
	arc=none smtp.remote-ip=13.76.78.106
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.76.78.106])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2D4D8606A31F
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 08:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D4D8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ncti-gba.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ncti-gba.cn
Received: from kevin-virtual-machine.localdomain (unknown [120.230.113.226])
	by ud-1 (Coremail) with UTF8SMTPA id MgGowEB2fhIBGzJrtyMxAA--.58253S2;
	Mon, 28 Dec 2026 16:17:25 +0800 (CST)
From: zengwenzheng <zengwenzheng@ncti-gba.cn>
To: mst@redhat.com,
	jasowangio@gmail.com,
	eperezma@redhat.com
Cc: xuanzhuo@linux.alibaba.com,
	rusty@rustcorp.com.au,
	linyunsheng@huawei.com,
	pabeni@redhat.com,
	virtualization@lists.linux.dev
Subject: [PATCH] tools/virtio: Handle missing feature options in virtio_test and vhost_net_test
Date: Mon, 28 Dec 2026 16:16:57 +0800
Message-Id: <20261228081657.1681327-1-zengwenzheng@ncti-gba.cn>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:MgGowEB2fhIBGzJrtyMxAA--.58253S2
X-Coremail-Antispam: 1UD129KBjvJXoWxAF1rXw18Jr13AF13ZrW5KFg_yoW5ZF4fp3
	y5AryYy39Fqr17J3WfJF18Ca4ruwsxAw4j9rsaq348W3Z8CrnxAw12kayrXFW7ArW0vF48
	C3WvgF9I9a48ZF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvIb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwV
	C2z280aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC
	0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr
	1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JMxkF7I0En4kS14v26r126r1D
	MxkIecxEwVAFwVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s
	026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_
	Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20x
	vEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE
	14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf
	9x07brmh7UUUUU=
X-CM-SenderInfo: 52hqw4xhq2xvtqj60ulwlnwufdof0/1tbiAwMRAmswv2tT-QAFs3

Both tests register --event-idx, --indirect, --virtio-1 and
--no-delayed-interrupt in longopts but do not handle the corresponding
getopt_long() return values. As a result, even the following commands
abort in the default case before reaching the help text:

  ./virtio_test --event-idx --help
  ./vhost_net_test --no-delayed-interrupt --help

Set the requested feature bits and clear the delayed interrupt flag
for --no-delayed-interrupt. This preserves the defaults and lets the
last option take effect when opposite options are given together.

Tested both binaries with each option followed by --help. Checked the
parsed flags in GDB before device setup for the default invocation and
all 16 combinations of opposing options in each binary.

OpenAI Codex identified the issue, wrote the change and commit message,
and ran the command-line and debugger tests.

Fixes: 4e53f78e5b06 ("tools/virtio: virtio_test tool")
Fixes: 4423fe40b03f ("virtio_test: support event index")
Fixes: 64d098886e0e ("virtio/tools: add delayed interupt mode")
Fixes: 43b09122ce6c ("tools/virtio: add virtio 1.0 in virtio_test")
Fixes: c5d3705cfd93 ("tools: virtio: introduce vhost_net_test")
Signed-off-by: zengwenzheng <zengwenzheng@ncti-gba.cn>
---
 tools/virtio/vhost_net_test.c | 12 ++++++++++++
 tools/virtio/virtio_test.c    | 12 ++++++++++++
 2 files changed, 24 insertions(+)

diff --git a/tools/virtio/vhost_net_test.c b/tools/virtio/vhost_net_test.c
index 566e15420bb6..73748577a202 100644
--- a/tools/virtio/vhost_net_test.c
+++ b/tools/virtio/vhost_net_test.c
@@ -484,20 +484,32 @@ int main(int argc, char **argv)
 			goto done;
 		case '?':
 			help(2);
+		case 'E':
+			features |= 1ULL << VIRTIO_RING_F_EVENT_IDX;
+			break;
 		case 'e':
 			features &= ~(1ULL << VIRTIO_RING_F_EVENT_IDX);
 			break;
 		case 'h':
 			help(0);
+		case 'I':
+			features |= 1ULL << VIRTIO_RING_F_INDIRECT_DESC;
+			break;
 		case 'i':
 			features &= ~(1ULL << VIRTIO_RING_F_INDIRECT_DESC);
 			break;
+		case '1':
+			features |= 1ULL << VIRTIO_F_VERSION_1;
+			break;
 		case '0':
 			features &= ~(1ULL << VIRTIO_F_VERSION_1);
 			break;
 		case 'D':
 			delayed = true;
 			break;
+		case 'd':
+			delayed = false;
+			break;
 		case 'n':
 			nbufs = strtol(optarg, NULL, 10);
 			assert(nbufs > 0);
diff --git a/tools/virtio/virtio_test.c b/tools/virtio/virtio_test.c
index b8deca893f12..e62ed83559d1 100644
--- a/tools/virtio/virtio_test.c
+++ b/tools/virtio/virtio_test.c
@@ -357,20 +357,32 @@ int main(int argc, char **argv)
 			goto done;
 		case '?':
 			help(2);
+		case 'E':
+			features |= 1ULL << VIRTIO_RING_F_EVENT_IDX;
+			break;
 		case 'e':
 			features &= ~(1ULL << VIRTIO_RING_F_EVENT_IDX);
 			break;
 		case 'h':
 			help(0);
+		case 'I':
+			features |= 1ULL << VIRTIO_RING_F_INDIRECT_DESC;
+			break;
 		case 'i':
 			features &= ~(1ULL << VIRTIO_RING_F_INDIRECT_DESC);
 			break;
+		case '1':
+			features |= 1ULL << VIRTIO_F_VERSION_1;
+			break;
 		case '0':
 			features &= ~(1ULL << VIRTIO_F_VERSION_1);
 			break;
 		case 'D':
 			delayed = true;
 			break;
+		case 'd':
+			delayed = false;
+			break;
 		case 'b':
 			if (0 == strcmp(optarg, "random")) {
 				batch = RANDOM_BATCH;

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.34.1

