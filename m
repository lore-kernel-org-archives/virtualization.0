Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.229.205.26
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441697;
	b=mAidEsW7TCZDJkqVnYO9tJVf19GNuM/AkaFpGmNn8WAy9LCQgUCohhF33ShW/dXnJH+I
	 LViErFs7HlA2OzE8e0PXTilMLecUAajR+SjuD6PrLNw15RS3WyiIrPPN1j8UKBxa9Xylg
	 lMVVRVz0ds2aWu2O7zp+0tHW0aqmCmUq5tlr5w2YrGNHEuwgV/U92622W6iQ+inJ9yeCU
	 vFSoM9xdQYaegI1GlAt7en7e+GrUqB1aDG879OF2Ha6Z8bkpVO6DUTMxojd1jIXMmLbTV
	 /APCWt3fgjDzgm5Pp9MK3i8wLN+RqJF4sy6xh9B04sAM5Hrds0wHSl0ZGjx8bUmjeWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441697;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=qO5DX9Ue9MUfCIDccmHYk2WTeHg30Ogz+YRNrSGpsGI=;
	b=zNf0fD6132VbO5QrVqqLu3fN4VHiIltA3SFk6P+z0tZePxACWy2mGN3kmFiIm9AA1K7f
	 iMgsH+uyg9ZALSv5LkOkxx0y4v7UmvQKqj2edowwvP3aq78w+ZPwSPzVWu4n+W/ktDqNp
	 tc11DlGkPfRLEBVBfdomvVDqJNjHDgQbNqRGjuC6aI/kSTkuNmLAB5qmYZqJHtezk+ZNl
	 r8QDJDllnE050ekSosVlyEfqWBbm6KVmqIeCbX2RGmDG97gW81rPTWCodlgcWsPbkZEUR
	 43q5WpOlRu/0MofsHENyy1F4KZOaynkQnFVmeEkyx+bPnlbB8namsBULwsx2ypJGzRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ncti-gba.cn;
	spf=pass smtp.mailfrom=ncti-gba.cn;
	arc=none smtp.remote-ip=52.229.205.26
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.229.205.26])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F0AE1606A31F
	for <virtualization@lists.linux.dev>; Mon, 28 Dec 2026 07:08:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0AE1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ncti-gba.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ncti-gba.cn
Received: from kevin-virtual-machine.localdomain (unknown [120.230.113.226])
	by ud-1 (Coremail) with UTF8SMTPA id MgGowEB2fRGiCjJrfuEwAA--.58164S2;
	Mon, 28 Dec 2026 15:08:04 +0800 (CST)
From: zengwenzheng <zengwenzheng@ncti-gba.cn>
To: mst@redhat.com,
	jasowangio@gmail.com,
	eperezma@redhat.com
Cc: xuanzhuo@linux.alibaba.com,
	zhaoguohan@kylinos.cn,
	virtualization@lists.linux.dev
Subject: [PATCH] tools/virtio: Track header dependencies for vhost_log_test
Date: Mon, 28 Dec 2026 15:07:08 +0800
Message-Id: <20261228070708.1672455-1-zengwenzheng@ncti-gba.cn>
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
X-CM-TRANSID:MgGowEB2fRGiCjJrfuEwAA--.58164S2
X-Coremail-Antispam: 1UD129KBjvJXoW7ury8ZF47Aw1DtFWUArWxtFb_yoW8GF4kpw
	1rKr9Iya1kZw13K3WfJFyaqr1Fkan2vry0gFy2g3WjkF1Yq3WUJrsFgayIgr4xArW8ZrWr
	Zay0gry5Ka4DCaUanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUv2b7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Cr1j6rxdM28EF7xvwV
	C2z280aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC
	0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWUAwAv7VC2z280aVAFwI0_Jr0_Gr
	1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JMxkF7I0En4kS14v26r126r1D
	MxkIecxEwVAFwVW8CwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s
	026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_
	JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20x
	vEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE
	14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa
	7IU5JOzDUUUUU==
X-CM-SenderInfo: 52hqw4xhq2xvtqj60ulwlnwufdof0/1tbiAwMRAmswv2tT-QABsz

vhost_log_test overrides CFLAGS to avoid the virtio kernel shims.
This also drops -MMD, so make leaves the binary unchanged after
an update to drivers/vhost/test.h or the installed UAPI headers.

Add -MMD to the target-specific flags so the existing dependency
file handling picks up vhost_log_test.d.

OpenAI Codex identified the issue, generated the change and commit
message, and tested incremental builds with GNU make.

Fixes: c74d1bd01a6a ("tools/virtio: add a vhost dirty log test")
Signed-off-by: zengwenzheng <zengwenzheng@ncti-gba.cn>
---
 tools/virtio/Makefile | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/virtio/Makefile b/tools/virtio/Makefile
index a4af5140a1..8a3903850c 100644
--- a/tools/virtio/Makefile
+++ b/tools/virtio/Makefile
@@ -6,7 +6,7 @@ vringh_test: vringh_test.o vringh.o virtio_ring.o
 vhost_net_test: virtio_ring.o vhost_net_test.o
 vhost_log_test: vhost_log_test.o
 # This test uses only the userspace API, without the virtio kernel shims.
-vhost_log_test vhost_log_test.o: CFLAGS = -g -O2 -Wall -Wextra -Werror -pthread -I../../usr/include
+vhost_log_test vhost_log_test.o: CFLAGS = -g -O2 -Wall -Wextra -Werror -MMD -pthread -I../../usr/include
 
 try-run = $(shell set -e;		\
 	if ($(1)) >/dev/null 2>&1;	\

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.34.1

