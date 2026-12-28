Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.61.118.208
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453627;
	b=WtPGHHP4tCKqrx3gmY1IxarKxxGr8CF4G4kbug8hMYeq0dyBJLpTOmLW7m1SpfXqkDtG
	 MgPiDv9ictBeWL1XELUYa0Yh6qYId7xWN/V9MBu9kSIDEXM6HJ9JvdE3RKTL/udkhIyix
	 djE+iRrQp9cHH1LnGZXllcLul7Gs3VxCuUW4Vz3bQyR4zRI7BYsiYuIBs8Zq9oCt0ISXS
	 s5lgVvgPyse6jHNbmwfTMkcD36dEKrTDBnewFqynfsbgns3oKjiHU84dSuo6BBeD0Xb+Y
	 Fin9gHXuZd9A/dRo6XrG7RWwFyrOzgyanfFRcwXKGrk6wLO/VLXzjxoSUTj0+rMwpGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453627;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=YPsNWmXAq8jS5RFr4BrkGLqbSBT69jIBw9oKvBUcqbM=;
	b=bUXQjOKVmqwlXc7fvTiV1rUBKIpxof/+LYg2fY9NIln2VY8pAcAfGL68TK4Qv5ZJ+wrV
	 Ln89itDiPN1HEoetGEPpLMF8OyhpK2GD+bfppEk4xHjqOj9pMa1beOmYbR9IEHDPf4nfC
	 t+OyI2hnWqEH+/BdR7t52nsxToU8pIDskQkggbGRXq331dyE+39LD0iAieJ81g3UQ4ekW
	 GuepEpv2Rq0AgyiLBqM2V/2lSi3x6X5MFO4GmeYoSFKGAz3VAceD8MljdsdDtGv28PebP
	 Ee1KFIVwmXXkODB+i0Lq+272QDX7qbXkjv78dvoKSoyTloYd6aDAjzj7BMTvQMHJQhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ncti-gba.cn;
	spf=pass smtp.mailfrom=ncti-gba.cn;
	arc=none smtp.remote-ip=130.61.118.208
Received: from fraoci-sdnproxy-2.icoremail.net (fraoci-sdnproxy-2.icoremail.net [130.61.118.208])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 50A85606A689
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 10:27:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50A85606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ncti-gba.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ncti-gba.cn
Received: from kevin-virtual-machine.localdomain (unknown [120.230.113.226])
	by ud-1 (Coremail) with UTF8SMTPA id MgGowECWnhJgOTJrmowxAA--.59253S2;
	Mon, 28 Dec 2026 18:26:55 +0800 (CST)
From: zengwenzheng <zengwenzheng@ncti-gba.cn>
To: mst@redhat.com,
	jasowangio@gmail.com,
	eperezma@redhat.com
Cc: xuanzhuo@linux.alibaba.com,
	virtualization@lists.linux.dev
Subject: [PATCH] tools/virtio: Kick pending buffers before sleeping in ringtest
Date: Mon, 28 Dec 2026 18:26:36 +0800
Message-Id: <20261228102636.1685876-1-zengwenzheng@ncti-gba.cn>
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
X-CM-TRANSID:MgGowECWnhJgOTJrmowxAA--.59253S2
X-Coremail-Antispam: 1UD129KBjvJXoW7tF4xur1DZw13Wr15tFyxKrg_yoW8Ww4DpF
	ZFkrnIyr4kur93twn3G3W5try09rs3Ar1fWrWrZa48Cw17X3Z2kr1fKry0qFW7Zr1rXw18
	Zr48WFy3K348AFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUv2b7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI
	64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8Jw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lc7CjxVAaw2AFwI0_JF0_Jw1l
	c2xSY4AK67AK6r4DMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I
	0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWU
	AVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcV
	CY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAF
	wI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa
	7IU5L4S3UUUUU==
X-CM-SenderInfo: 52hqw4xhq2xvtqj60ulwlnwufdof0/1tbiAwMRAmsyEOwXJAAAsF

In sleep mode the guest only checks whether to kick the host after
submitting a full batch. If the ring fills up before then, the guest
can wait for a completion while the host is asleep waiting for a kick.
The same can happen with a partial batch at the end of a run.

For example, the following command can hang with both threads asleep:

  ./ring --sleep --ring-size 4 --batch 8 --run-cycles 16

Check for a pending batch before enabling completion notifications and
use kick_available() to honor the host's event suppression. Reset the
batch counter so the next batch starts fresh. Leave polling unchanged.

Tested ring, virtio_ring_0_9, virtio_ring_inorder and virtio_ring_poll
with short and full batches, a ring smaller than the batch, index
wraparound and polling.

OpenAI Codex identified the issue, wrote the fix and commit message,
and ran the tests.

Fixes: 481eaec37e91 ("tools/virtio: add ringtest utilities")
Signed-off-by: zengwenzheng <zengwenzheng@ncti-gba.cn>
---
 tools/virtio/ringtest/main.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/tools/virtio/ringtest/main.c b/tools/virtio/ringtest/main.c
index e471d8e7cf..0037d7e7cf 100644
--- a/tools/virtio/ringtest/main.c
+++ b/tools/virtio/ringtest/main.c
@@ -148,6 +148,11 @@ static void __attribute__((__flatten__)) run_guest(void)
 		assert(completed <= bufs);
 		assert(started <= bufs);
 		if (do_sleep) {
+			/* The host may be asleep with a partial batch pending. */
+			if (tokick != batch) {
+				kick_available();
+				tokick = batch;
+			}
 			if (used_empty() && enable_call())
 				wait_for_call();
 		} else {

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.34.1

