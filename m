Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=20.188.111.126
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453665;
	b=zP6KA3RAC6CEXJVIB5jdD9tR4d+nkeJ/6LgI0uoOATU3XhXzEDr1dc2u7YVTMLb+Oi/v
	 EvKXo6LrS4IVPwzRoaSaVB5B8qOmPpwKZAsLK/jXNkEJewAPpi6B1NmTsZ/8OQVTsrVed
	 xlrR0fVe+wtJbEiJiYAAOCKan5S1EuU/1MEUJR/UhEbApShhDF+sSBL3rld9Ha9ePmAf1
	 vkzIg5cek7VXmRXu4TIsSRTW2D9i7uY/HzxKtxJ9rHTQg2F8bbM6HG7CyWv1zF5m1ZUTm
	 j8G1ZH8PO0RPQRGTuaMYwKTzbs6Kzp2PSZ1436W+4cWUXjF5lxZX9k2ImveDfaF4nGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453665;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=X1qBo8mVGipslAvYMNXFP1t80fvvf4K58bLbRwB3heI=;
	b=cW2fVWoZuKwgzdatEHTSXel0HaZ+0RmfGD8wTL6KavVWnsupOSnG4l1AVJ6cpd3L2Qvl
	 LSFoC+iuKsPxBYKqshM3w5lRKXDkLXTTmenOLvGxwxb9mPjrhIOpflwYE7THfE0GQzjz4
	 r1JAvwxZPkeSYhrPhOnjyUud8bxWsH5gClLMDOVCMIInfxYT7pN/qtCj/Zh9eaqK7SFnM
	 yIC/Bi4d3XCe/BVD6PB01g/cvGvJaAPgf8Z3AwriVeb4OkU2i1IVbi2pxXyws4RhQZxq2
	 XAXZ6NQApPAXg3Ej+FJTH2vijk8vEykzGB2WKu4fSDU+3IdCKCgtUQ3AvVUVAgxuhUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ncti-gba.cn;
	spf=pass smtp.mailfrom=ncti-gba.cn;
	arc=none smtp.remote-ip=20.188.111.126
Received: from azure-sdnproxy.icoremail.net (l-sdnproxy.icoremail.net [20.188.111.126])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 43E80606A31F
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 10:27:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43E80606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ncti-gba.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ncti-gba.cn
Received: from kevin-virtual-machine.localdomain (unknown [120.230.113.226])
	by ud-1 (Coremail) with UTF8SMTPA id MgGowEAGjxh7OTJr4YwxAA--.59256S2;
	Mon, 28 Dec 2026 18:27:35 +0800 (CST)
From: zengwenzheng <zengwenzheng@ncti-gba.cn>
To: mst@redhat.com,
	jasowangio@gmail.com,
	eperezma@redhat.com
Cc: xuanzhuo@linux.alibaba.com,
	virtualization@lists.linux.dev,
	surenb@google.com
Subject: [PATCH] tools/virtio: Fix the ptr_ring benchmark build
Date: Mon, 28 Dec 2026 18:27:05 +0800
Message-Id: <20261228102705.1685920-1-zengwenzheng@ncti-gba.cn>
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
X-CM-TRANSID:MgGowEAGjxh7OTJr4YwxAA--.59256S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Zr1kKw1rAw1rJw1fAF47urg_yoW8Cr47pF
	Wak345Aws5ZFy3Gwn7Aa43Ww15uws7Gr1kJw1fZ34UZ3W3J3W0v3s7KF1agFy2vr40y3WU
	ur1vvr1rtF4qvw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUv2b7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI
	64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15McIj6I8E87Iv67AKxVWUJVW8Jw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lc7CjxVAaw2AFwI0_JF0_Jw1l
	c2xSY4AK67AK6r4DMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I
	0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWU
	AVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcV
	CY1x0267AKxVW8JVWxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAF
	wI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa
	7IU5kkuDUUUUU==
X-CM-SenderInfo: 52hqw4xhq2xvtqj60ulwlnwufdof0/1tbiAwMRAmsyEOwXJAABsE

The ptr_ring benchmark includes the kernel ptr_ring.h directly and
provides its own userspace allocation helpers. The header now uses
kmalloc_array_noprof(), kvmalloc_array_noprof(), alloc_hooks() and
data_race(), which are missing from the benchmark. This breaks the
ptr_ring target and the default ringtest build.

Map both array helpers to the existing userspace kmalloc_array() and
evaluate the wrapped expressions directly, since the benchmark does
not use kernel allocation profiling or KCSAN.

Built all six ringtest binaries with -Werror and ran ptr_ring for
100000 cycles each with ring sizes of 8, 64, 256 and 1024.

OpenAI Codex reproduced the failure, wrote the fix and commit message,
and ran the build and runtime tests.

Fixes: 2c321f3f70bc ("mm: change inlined allocation helpers to account at the call site")
Fixes: d748047af135 ("ptr_ring: disable KCSAN warnings")
Signed-off-by: zengwenzheng <zengwenzheng@ncti-gba.cn>
---
 tools/virtio/ringtest/ptr_ring.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/tools/virtio/ringtest/ptr_ring.c b/tools/virtio/ringtest/ptr_ring.c
index c9b26335f8..ea0e664124 100644
--- a/tools/virtio/ringtest/ptr_ring.c
+++ b/tools/virtio/ringtest/ptr_ring.c
@@ -58,9 +58,14 @@ static void kfree(void *p)
 		free(p);
 }
 
-#define kvmalloc_array kmalloc_array
+#define kmalloc_array_noprof kmalloc_array
+#define kvmalloc_array_noprof kmalloc_array
 #define kvfree kfree
 
+/* The userspace benchmark has neither allocation profiling nor KCSAN. */
+#define data_race(expr) (expr)
+#define alloc_hooks(expr) (expr)
+
 static void spin_lock_init(spinlock_t *lock)
 {
 	int r = pthread_spin_init(lock, 0);

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.34.1

