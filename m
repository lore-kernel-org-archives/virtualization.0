Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928787;
	b=DxPMiKijGSsiyw1jjuDWkt1LMEca4zkcbAwaLetuC0q9hrHAMemeosiB4WZ4eu0wp73t
	 Jq0O6o6PlZOObrvc5rZ8Jzaa1zktjVBOx4Fr5ya3TbBDHu5HHHpHfLY2iZDsgXCELmFqI
	 kgdgNcxEliI7rlaV/TjF7ffkQprs2OkFPgTHIc9HNb9yuuSaiEs0Pn8Yh3dM+as1Dl2j7
	 d2dNjjFRQGBO9UHITYrE8iO+mXfpodT0fR8PQB2cT5MvVFd1nt6kP/WsrLE8AGIu/JAnM
	 tZ5tU+iLrWm/PKHNXhygbBRFbRGSyZ23oV8s+0az8UytVW0bPqEQXx4oT4CI2ohTO7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N53CvFDEaJ3/llDsRexir9eNgaxvNbNtnPmmTx90e0k=;
	b=GTH5iqIMia6Uj/t9swdbOwNyo6LpOMGIIyEoys09zn+IORdbnHahjXuzSUjjoQ02XAVB
	 yvyjeV20P20vPj50kK61ELcats4Va2DOF5vjreitrlieMV3VWtgAbQj/enIThBE2K4ydL
	 p5WnC7P/Hq7a1qcEKTZyvjvu2zSJrBqhG781VU+JdUsinr0QsJqXJasnH7CH7tKpq9bfA
	 aykoU0yWJWGnVUmBOfWK9brpxrNP7841OQ9ad456Ia1IDJ/u0Af5V7j4XU5VVZYv3VPG/
	 nZtKRCSGGmkR+sN3pygXcZsFqTpN6XqcQYUtNDxlvWENMLTZfcaVfgpxIvYEjP4mEFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b6nZPf62;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC582606A685
	for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 18:53:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC582606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b6nZPf62
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso1508035e9.1
        for <virtualization@lists.linux.dev>; Thu, 10 Dec 2026 10:53:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796928785; x=1797533585; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N53CvFDEaJ3/llDsRexir9eNgaxvNbNtnPmmTx90e0k=;
        b=b6nZPf62+UsvQo8X7ixgAJsWOQY4D9cuc4KGI+EGfM43us0chRqqinlrwCgSlhcJGa
         vWAgFuumCAuGQ+e77mf9iPNMaACjRUelrfknPbqLxl6w3anCaFZRJX9GQVjCwDiBPzwl
         4MgldbXyuNcv1lX74R08VKzK4tTVmRGv83uNp1rss3fjrUV6aEEWcCtFQvWJk3Veax4c
         KnyFOIbCG+UkW/xpuv3PizWKljypT/21iGDWzE40zeiWZTATW0cVXSbqYCWRYzwooHa9
         mQZJwhrdfPLNdowYqYsNETHYzOvvuOFAOEiSoVnhSiZcTx9laihAbhtZ46m7vbISUrW7
         3DEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928785; x=1797533585;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N53CvFDEaJ3/llDsRexir9eNgaxvNbNtnPmmTx90e0k=;
        b=h/g1zpMnkRNAF/jcOvlqPA5z6mX5InW9zjYgLwRxDpcEjj99OQh8nPDo8Km0haLkId
         BtBlNd88gHQz0/ffcA0DEzjEsSZpXKjSgPEeGDHPUzcU4tA2bHREDYf8koO/8OXCyJ+E
         QsmVMEeJvnrkyovB6QCsbmTG9DEbtwP5tOVfcnDicQpKYwxk1t0KUxud2W5iAA20WUsa
         GDzTbXRhRsSaCVsaBEgkEqV4F+TVd1YL16m6AulbBbjFa+/ynQxb/ocCgDv+U+qqNDia
         G5naAMaw+qBMvXDRYjodp0eQJWJ768ly9VFVKo+m0ma1BRzKIlN/Vgo77cIH8nNmjiMI
         KmvQ==
X-Forwarded-Encrypted: i=1; AL+hErF/lMNSYwM+XmuT1Ppxrlkjwa3LbvUbyFzqlzLgcfrVNGkfW0RPLT9j+IbGa1FQYuqF/XhpNHdGr/mIf7nKHQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/bs0c9KwjN2yJMC6+1ub/eKHmti/5mdj+5xJv5qNJSZodbf/Nn
	YuwBVSK9Bv9eBIn30Qax7FFhIobSYKvKcy+UQu7Z5G8CWd8ktZ/MtAd2
X-Gm-Gg: AZFdTZejF/vZ21iKtwehArawsnglGf6yZOWMJ5RYwE8KyyfI/ssuBUJHzXHdWFxqqlJ
	QzNHvLGhhl0wuGnvphSH0HDlrz1lxM5gmq37SMhdNQs28qAyCnZ5PVhiZUijUdpv09hCPu1yiBh
	dQYzBBM49dsGsR08PcqeAxlmvtpucAvXeNEUEnSPGJlUdUBrEwmPgA9UwOV+uJiXpnpk1NyRRnO
	awIe0a6clFg3cnB0lWYGoO34whVgbmKtuvzmw45sj9tAOQjPSA19iDikjNuNcKyc/T6XOtkozYp
	PnyDtWulDxO8IltzRUMT/NSjac0/lSJYUnPYOp/VDcVv3G/iUsmh6VeeMBiz00741EG/OxR/D28
	4uJq1N1zjgtUO/wrx7ZaLcNA/pIeAlCJQ88+c6UB83R/8ZCl8jf/TZ0lJ+LxLYJ+dcf9mbZ23Ii
	K8Qa6ErULzasdyJjHpk82NILyOaaJhjqC+Wou3UtU3APeMq+8WZ8CEZh+v3b6SfpxLt9KKTbZJm
	X5bVA2CYi/eOm9tWrdCsufw0kDy/Njda8RH+Nmcsk6IYab/QeC7jzhWUqLAVkn7Q52YPjMCONJu
	5HnUwuhGn1Bj5/9UPLHFoz1qWXQRDtgvOSI=
X-Received: by 2002:a05:600c:46c6:b0:4bb:efbd:20fb with SMTP id 5b1f17b1804b1-4bc27baadd5mr4414325e9.32.1796928785069;
        Thu, 10 Dec 2026 10:53:05 -0800 (PST)
Received: from gmail.com ([2a00:1bb8:11c:be97:58ac:63c1:646f:5db9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a33c66sm3641265e9.3.2026.12.10.10.53.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:53:04 -0800 (PST)
From: Stjepan Poljak <stjepan.poljak@gmail.com>
To: Stefano Garzarella <sgarzare@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 1/2] bpf: Add a map_get_pages map operation
Date: Thu, 10 Dec 2026 19:52:53 +0100
Message-ID: <20261210185254.555018-2-stjepan.poljak@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210185254.555018-1-stjepan.poljak@gmail.com>
References: <20261210185254.555018-1-stjepan.poljak@gmail.com>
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

A BPF ring buffer can be read outside the kernel only by mapping it
into a user process, as its pages are private to ringbuf.c. A
hypervisor can read guest memory directly, so a guest kernel that tells
it where the pages are lets it consume the ring buffer with no copies
and no exits, and with no process in the guest. Add map_get_pages, an
operation that gives the pages mmap() would map, in the same order and
each once, and bpf_map_get_pages() to call it. Like snprintf(), it
fills up to max and returns how many there are, so a max of 0 sizes
the array. Only maps whose pages are fixed for their lifetime implement
it, so that a caller holding a map reference may keep using them; ring
buffers do, and give the consumer and producer position pages and then
the data pages. It gives struct pages, so how they are addressed, by
physical address or through the DMA API, is the caller's to decide.

Signed-off-by: Stjepan Poljak <stjepan.poljak@gmail.com>
---
 include/linux/bpf.h  | 10 ++++++++++
 kernel/bpf/ringbuf.c | 16 ++++++++++++++++
 kernel/bpf/syscall.c | 12 ++++++++++++
 3 files changed, 38 insertions(+)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index ff0436781293..0060f96306e1 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -148,6 +148,15 @@ struct bpf_map_ops {
 				     u64 imm, u32 *off);
 	int (*map_mmap)(struct bpf_map *map, struct vm_area_struct *vma);
 	vm_fault_t (*map_mmap_fault)(struct bpf_map *map, struct vm_fault *vmf);
+	/*
+	 * Fills pages with up to max of the pages mmap() maps from offset 0,
+	 * in order and each once, and returns how many there are, which may
+	 * be more than max: a max of 0 sizes the array. Only maps whose pages
+	 * are fixed for their lifetime implement it, so the pages stay the
+	 * map's until it is freed, and a caller that keeps a reference to the
+	 * map may keep using them.
+	 */
+	int (*map_get_pages)(struct bpf_map *map, struct page **pages, u32 max);
 	__poll_t (*map_poll)(struct bpf_map *map, struct file *filp,
 			     struct poll_table_struct *pts);
 	unsigned long (*map_get_unmapped_area)(struct file *filep, unsigned long addr,
@@ -2918,6 +2927,7 @@ void __bpf_obj_drop_impl(void *p, const struct btf_record *rec, bool percpu);
 
 struct bpf_map *bpf_map_get(u32 ufd);
 struct bpf_map *bpf_map_get_with_uref(u32 ufd);
+int bpf_map_get_pages(struct bpf_map *map, struct page **pages, u32 max);
 
 /*
  * The __bpf_map_get() and __btf_get_by_fd() functions parse a file
diff --git a/kernel/bpf/ringbuf.c b/kernel/bpf/ringbuf.c
index 447863ece26a..1283c8b79e52 100644
--- a/kernel/bpf/ringbuf.c
+++ b/kernel/bpf/ringbuf.c
@@ -241,6 +241,20 @@ static void bpf_ringbuf_free(struct bpf_ringbuf *rb)
 	bpf_map_area_free(pages);
 }
 
+/*
+ * The consumer and producer position pages, then the data pages, each
+ * once: rb->pages has them so from RINGBUF_PGOFF, and only the kernel's
+ * mapping of them has the data pages twice.
+ */
+static int ringbuf_map_get_pages(struct bpf_map *map, struct page **pages, u32 max)
+{
+	struct bpf_ringbuf *rb = container_of(map, struct bpf_ringbuf_map, map)->rb;
+	u32 n = rb->nr_pages - RINGBUF_PGOFF;
+
+	memcpy(pages, rb->pages + RINGBUF_PGOFF, min(n, max) * sizeof(*pages));
+	return n;
+}
+
 static void ringbuf_map_free(struct bpf_map *map)
 {
 	struct bpf_ringbuf_map *rb_map;
@@ -380,6 +394,7 @@ const struct bpf_map_ops ringbuf_map_ops = {
 	.map_alloc = ringbuf_map_alloc,
 	.map_free = ringbuf_map_free,
 	.map_mmap = ringbuf_map_mmap_kern,
+	.map_get_pages = ringbuf_map_get_pages,
 	.map_poll = ringbuf_map_poll_kern,
 	.map_lookup_elem = ringbuf_map_lookup_elem,
 	.map_update_elem = ringbuf_map_update_elem,
@@ -395,6 +410,7 @@ const struct bpf_map_ops user_ringbuf_map_ops = {
 	.map_alloc = ringbuf_map_alloc,
 	.map_free = ringbuf_map_free,
 	.map_mmap = ringbuf_map_mmap_user,
+	.map_get_pages = ringbuf_map_get_pages,
 	.map_poll = ringbuf_map_poll_user,
 	.map_lookup_elem = ringbuf_map_lookup_elem,
 	.map_update_elem = ringbuf_map_update_elem,
diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 60c4d84b9aba..8ddeea8870a1 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -1725,6 +1725,18 @@ void bpf_map_inc_with_uref(struct bpf_map *map)
 }
 EXPORT_SYMBOL_GPL(bpf_map_inc_with_uref);
 
+/*
+ * For a consumer of a map's memory other than a mmap() of it, e.g. a
+ * hypervisor that reads it through the guest's physical memory: see
+ * map_get_pages in struct bpf_map_ops.
+ */
+int bpf_map_get_pages(struct bpf_map *map, struct page **pages, u32 max)
+{
+	if (!map->ops->map_get_pages)
+		return -EOPNOTSUPP;
+	return map->ops->map_get_pages(map, pages, max);
+}
+
 struct bpf_map *bpf_map_get(u32 ufd)
 {
 	CLASS(fd, f)(ufd);
-- 
2.53.0

