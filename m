Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798310978;
	b=qYKkkhXBy3wY7yFlm+f3mK/gi4fglmvrFvnowVpQf+/EGIHQKQEim8lLuueXS4ZrFSEH
	 Y09Vd1vKZo1gTtHqkVfIV30b0c/HPtSdXsuuE6g1DTtsBn7yTAq4LSY3GgYktKgm6cLNh
	 /7/ecklsD5anJyS9h8NhRSiM6/zlGLktV+KwPfCmYahoL3t/Z0j1kWrlRkoAG5ulZiWMQ
	 hH0x1onwBaGbDx4TwvZExQFjX+qEykE4e8jnRC8EOc6VHIAk02dwKt4wwQoko2ul+Zs2v
	 8UGRRreHErToJRWDwO455O+drXvxMAJL/162QCiNSdSZ+N2zz6m/4TRF7RgMcX9/Vpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798310978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=z4kI8dq89EN9fcZMRQKW3IvQrduAFHSeowJkUgS8FK0=;
	b=L4KD49sOVVQNZ1bazJiRF/4qECAzirFBS3rf/7T/SOEJB2j4LW52QeAKkeVjC/g6cbKM
	 esEmuvQSY3dRQ1zJRc95safh+u3Jzy2zpADyqDnyLkMyVK5gFAkumTP1zRtNRYmKhEfZ7
	 U+1/iksS2wlYv+Qp3l1gBuRqhpp5r2mMEj45c9lEvn7uA7ta3Gyn87+qe7nbfXG6YHTYL
	 7TEqqYjdNeR9KyBnCqVNYj7z32b//H9y+gISFjtlGaAMV8sAqUcssK7wae/vYfNJ2OmoT
	 D1H5WKhEkP3XfXOPP+MqG8W16pNuM6ljBPXKIPJYfW0ZuLhvuHLLWjhlqXxNh68uoMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eoAE13b7;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C23FF606A31A
	for <virtualization@lists.linux.dev>; Sat, 26 Dec 2026 18:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C23FF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eoAE13b7
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so34536765e9.3
        for <virtualization@lists.linux.dev>; Sat, 26 Dec 2026 10:49:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798310976; x=1798915776; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z4kI8dq89EN9fcZMRQKW3IvQrduAFHSeowJkUgS8FK0=;
        b=eoAE13b7SgO6WlPcFnbW6K28PMerP71Qbw9Zi5Sf7t5wE6R5Dz42uLJZSstlL2+lcy
         iPy2lLCA5wkgN1FJUSROWZPFz1N7R06h3JyFNHa65+oVLtvSRh6zPK/LDltX/28mF+QX
         eVfXUQeGZaIAUfDsYhpY3WRmJLvSTOO1Y2TvwOutEmEvHGz+5z7OEJvczbkiz+crcT13
         mojuqJlgGgiWrYI6X4rEO774a8MJGMcf9/aErnOSS7G5ZhtL3fLTJwvYwofD63aTCXaZ
         UZVsFkPX7V1ZFOP4lsGY/3PS3Rh4Vx1JMezSXYle0/NQa7Bw1L8Qb26BcdYk2aA4eBAV
         OTDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798310976; x=1798915776;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z4kI8dq89EN9fcZMRQKW3IvQrduAFHSeowJkUgS8FK0=;
        b=t/jY8FifNmMAY8uKZbrE1f/okRSkUFBm6n/4SUlVrcv4vAzcoguTOes6svW6MYd+Ae
         eSqPkf1HAHWrG6z+R9VaOgsTSFQeYMpjK/Pyz3h7gdpTauK+ZAe286lkR1TMDmHyFq9x
         RL1DsqLrh1NInEIFC1QETdzl6Yx9jgcAIoXXQV/bvyq+t1i/CRMx7KNl6YOHpneRTCnQ
         PREFxG/CkkxZqfiVQ5C9tQJpQFfYldD2b4HNq/T3m30ZHzVfJ5V8CHZjnFxap5ETXVTl
         FfHUZ9kIzp80Vnrm97QlSzC0fS6KHJ1O5yeb4/+v4Mo/LbzxRhvoIk8IEUiUOXcYlnIR
         nIMA==
X-Forwarded-Encrypted: i=1; AL+hErG4BaOmghSdrqjeHE7NPgMjzutrRPSvkIiMsU1IBjXc4wGZ7G7TO9v0gAg/t2WjpJKkxuNxEDCdAx6Oqi+ldw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHDLfzu8yKmf7S69MxnsxqdIpra5Kmn80AJVC17HgftsDmM3Cux
	WPv4Xk4n8NBXLEYoTYbaQDgL/+yirBfGvzkVTF2fJIa5adcObP+vDbxT
X-Gm-Gg: AZFdTZfD9Tjta5StyzNHrwSafugB4EhGZTUPZsnsQyE0dpUJFkDCPdfPdt1TezW94og
	MrgjJMv26HVhx35PrMN5NyRvW0dRjCV+G0uIFNZix4CJOEVfc3F0+hs4UJCPSRxsCL4Y85nlC9P
	p/PpboSYiGXIDTVOdQ+3xpLcaDSghSP8O/Y4S0b2uuGdK5chfOf8GwBEnIUjabS3rC3/gV3W4BA
	XjEKIxckFH6XT69ij507xnmkn7Snu4vccdQWBxErVsTpw5DBqU7kV5Lp2ESDISvqcTzguKO1Kyj
	4JkVUc9HRXF8mo/W/7+cs98WhtzPrfAotYmATrrNOk7JKLDszYCxlK/TlEMr0UZJFxr43oluQTT
	XSjP77H5JtTgJNEzPZlkw7txjHvwX+CPdklJ4jsz7w0KFrAFe2rdOCbemQViESr4mO39YQT538A
	TJTSlCnIcRL+e/8J8zy4DYG/SqhIILk2oQq4H8MByx6KuFC2XjnmWjNKWvi6tTS3D27zOEnF5HH
	hmAj3N1ywCFMZog2YTq3l7KOA2N4bZ+LuWwny4fxcj7syFSiq3utp5ietqkF/nm5eNEpkv749fx
	5x/HonMxu4UcNh0AMwZPLGuhgFQo6GMpCHbsc0sOCXr6ZnmAzVKP0mAOSt56wuDgsslM4MM=
X-Received: by 2002:a05:600c:83cf:b0:4bd:d5b5:db50 with SMTP id 5b1f17b1804b1-4bdd5b5e0b5mr191910105e9.10.1798310976137;
        Sat, 26 Dec 2026 10:49:36 -0800 (PST)
Received: from DESKTOP-OL07BOP.localdomain ([87.116.177.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm50036505f8f.57.2026.12.26.10.49.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 10:49:35 -0800 (PST)
From: Hristos Nenkov <nenkov2004@gmail.com>
To: gmaglione@redhat.com
Cc: vgoyal@redhat.com,
	stefanha@redhat.com,
	miklos@szeredi.hu,
	eperezma@redhat.com,
	virtualization@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	fuse-devel@lists.linux.dev
Subject: [PATCH] virtiofs: Use one scatterlist per request direction
Date: Sat, 26 Dec 2026 19:49:06 +0100
Message-ID: <20261226184906.441754-1-nenkov2004@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

virtio_fs_enqueue_req() constructs a pointer array for one-entry
scatterlists. Requests with more than six entries require separate
allocations for the pointer array and the scatterlist storage.

Initialize the scatterlist storage once. Mark the last readable
entry and, if a reply is expected, the last writable entry. Pass
one head per direction to virtqueue_add_sgs(), which counts the
entries by walking each list.

Keep six entries and two heads on the stack. Larger requests need
one allocation for SG storage per attempt. Preserve the argument
buffer, segment boundaries, mapping directions and retry handling.

I used OpenAI Codex to develop and review the SG layout, generate
failure-path tests, analyze the paired timings and draft this
message.

Signed-off-by: Hristos Nenkov <nenkov2004@gmail.com>
---
Tested this change alone against linux-next 1c7085b7b1c1. The
allocation saving is the motivation. The I/O timings do not
establish a throughput improvement.

An extracted model compared 9720 flattened streams and exercised
allocation failures, queue exhaustion and submission errors. In
1944 successful heap cases the number of SG allocations fell from
3888 to 1944, excluding the argument buffer. A synthetic case
with zero aggregate non-page argument length hit the existing
count warning in both models. Real reachability remains open.

Under QEMU TCG both kernels passed normal and forced guest DMA API
tests with KASAN, UBSAN, lockdep, DEBUG_SG and DMA_API_DEBUG.
A separate emulated VT-d test used a read-only virtio-blk adapter
to exercise the SG preparation code on split and packed rings.
That test did not exercise the virtio-fs IOTLB path.

The I/O comparison used one vCPU on a Ryzen 7 4800H, with QEMU
and KVM nested in WSL2. Both arms used identical config, initramfs
and virtio_ring code. Both used a test build of virtiofsd 1.15.0
that replies to FUSE_DESTROY. This separate backend change avoids
a short-reply warning seen with the stock daemon on unmount.

The new KVM study used 64 comparison pairs, 32 per order, and
eight baseline pairs. QEMU and the backend were pinned to separate
WSL logical CPUs. Host data matched on all 144 boots. Each boot
used one warmup and seven timed batches per case. Host times
include a serial handshake. Guest TSC intervals cover the I/O
loop. Verification and final fsync were outside the loop.

Positive savings mean shorter host time per operation. Individual
and simultaneous intervals use ranks 24/41 and 18/47 of 64 pairs.
The latter adjust across six I/O and 80 separate exec endpoints.
Plain buffers use ordinary pages. The other cases use THP.

Workload               Saved %    Individual      Simultaneous  Wins
Read plain 128 KiB      0.156  -0.553   1.311  -3.369   2.231  36
Read THP 4 KiB         -0.175  -0.895   0.999  -1.481   2.195  31
Read THP 128 KiB       -0.124  -3.244   1.472  -4.151   2.535  31
Write plain 128 KiB     0.121  -1.434   1.938  -3.448   3.221  33
Write THP 4 KiB         0.087  -1.727   1.476  -2.807   2.256  32
Write THP 128 KiB      -0.206  -1.874   1.051  -3.519   2.986  31

All six intervals include zero. Five adjusted intervals still
allow a 2% loss. Baseline-only signed medians were -2.39% for
128 KiB THP reads and -3.07% for plain 128 KiB writes. The
earlier 16-pair KVM study showed a 6.29% median saving for 128 KiB
THP writes, with a wide interval spanning zero. That apparent gain
did not repeat. All pairs in the new study are included.

An earlier RFC [1] put SG storage in fuse_req for mapping outside
the virtqueue lock. This change keeps the existing storage lifetime.

[1] https://lore.kernel.org/virtualization/20250221170626.261687-3-eperezma@redhat.com/

A further functional run used QEMU TCG, emulated Intel VT-d,
and a synthetic vhost-user-fs peer serving one RAM file.
Both images passed split and packed queues with direct
descriptors. Per boot, ten write/read pairs transferred
290816 bytes each way. The peer checked IOTLB misses, updates,
invalidation and non-identity data translations. The guest
reported zero DMA API errors. No physical IOMMU or production
backend was tested in this run.

 fs/fuse/virtio_fs.c | 60 +++++++++++++++++++++++++--------------------------
 1 file changed, 29 insertions(+), 31 deletions(-)

diff --git a/fs/fuse/virtio_fs.c b/fs/fuse/virtio_fs.c
index bc177448617d4d9994604cc0f4f90a40df6af2e5..5211ed3271571363993e8d07e08be083d5af6b75 100644
--- a/fs/fuse/virtio_fs.c
+++ b/fs/fuse/virtio_fs.c
@@ -1403,7 +1403,6 @@ static unsigned int sg_init_fuse_folios(struct scatterlist *sg,
 	unsigned int this_len;
 
 	for (i = 0; i < num_folios && total_len; i++) {
-		sg_init_table(&sg[i], 1);
 		this_len =  min(folio_descs[i].length, total_len);
 		sg_set_folio(&sg[i], folios[i], this_len, folio_descs[i].offset);
 		total_len -= this_len;
@@ -1427,7 +1426,7 @@ static unsigned int sg_init_fuse_args(struct scatterlist *sg,
 
 	len = fuse_len_args(numargs - argpages, args);
 	if (len)
-		sg_init_one(&sg[total_sgs++], argbuf, len);
+		sg_set_buf(&sg[total_sgs++], argbuf, len);
 
 	if (argpages)
 		total_sgs += sg_init_fuse_folios(&sg[total_sgs],
@@ -1450,28 +1449,25 @@ static int virtio_fs_enqueue_req(struct virtio_fs_vq *fsvq,
 				 struct fuse_req *req, bool in_flight,
 				 gfp_t gfp)
 {
-	/* requests need at least 4 elements */
-	struct scatterlist *stack_sgs[6];
-	struct scatterlist stack_sg[ARRAY_SIZE(stack_sgs)];
-	struct scatterlist **sgs = stack_sgs;
+	struct scatterlist *sgs[2];
+	struct scatterlist stack_sg[6];
 	struct scatterlist *sg = stack_sg;
 	struct virtqueue *vq;
 	struct fuse_args *args = req->args;
 	unsigned int argbuf_used = 0;
-	unsigned int out_sgs = 0;
-	unsigned int in_sgs = 0;
+	unsigned int out_nents = 0;
+	unsigned int in_nents = 0;
 	unsigned int total_sgs;
-	unsigned int i, hash;
+	unsigned int hash;
 	int ret;
 	bool notify;
 	struct fuse_pqueue *fpq;
 
 	/* Does the sglist fit on the stack? */
 	total_sgs = sg_count_fuse_req(req);
-	if (total_sgs > ARRAY_SIZE(stack_sgs)) {
-		sgs = kmalloc_objs(sgs[0], total_sgs, gfp);
+	if (total_sgs > ARRAY_SIZE(stack_sg)) {
 		sg = kmalloc_objs(sg[0], total_sgs, gfp);
-		if (!sgs || !sg) {
+		if (!sg) {
 			ret = -ENOMEM;
 			goto out;
 		}
@@ -1482,27 +1478,31 @@ static int virtio_fs_enqueue_req(struct virtio_fs_vq *fsvq,
 	if (ret < 0)
 		goto out;
 
+	/* Use one terminated scatterlist per direction. */
+	sg_init_table(sg, total_sgs);
+	sgs[0] = sg;
+
 	/* Request elements */
-	sg_init_one(&sg[out_sgs++], &req->in.h, sizeof(req->in.h));
-	out_sgs += sg_init_fuse_args(&sg[out_sgs], req,
-				     (struct fuse_arg *)args->in_args,
-				     args->in_numargs, args->in_pages,
-				     req->argbuf, &argbuf_used);
+	sg_set_buf(&sg[out_nents++], &req->in.h, sizeof(req->in.h));
+	out_nents += sg_init_fuse_args(&sg[out_nents], req,
+				       (struct fuse_arg *)args->in_args,
+				       args->in_numargs, args->in_pages,
+				       req->argbuf, &argbuf_used);
+	sg_mark_end(&sg[out_nents - 1]);
 
 	/* Reply elements */
 	if (test_bit(FR_ISREPLY, &req->flags)) {
-		sg_init_one(&sg[out_sgs + in_sgs++],
-			    &req->out.h, sizeof(req->out.h));
-		in_sgs += sg_init_fuse_args(&sg[out_sgs + in_sgs], req,
-					    args->out_args, args->out_numargs,
-					    args->out_pages,
-					    req->argbuf + argbuf_used, NULL);
+		sgs[1] = &sg[out_nents];
+		sg_set_buf(&sg[out_nents + in_nents++],
+			   &req->out.h, sizeof(req->out.h));
+		in_nents += sg_init_fuse_args(&sg[out_nents + in_nents], req,
+					      args->out_args, args->out_numargs,
+					      args->out_pages,
+					      req->argbuf + argbuf_used, NULL);
+		sg_mark_end(&sg[out_nents + in_nents - 1]);
 	}
 
-	WARN_ON(out_sgs + in_sgs != total_sgs);
-
-	for (i = 0; i < total_sgs; i++)
-		sgs[i] = &sg[i];
+	WARN_ON(out_nents + in_nents != total_sgs);
 
 	spin_lock(&fsvq->lock);
 
@@ -1515,3 +1515,3 @@ static int virtio_fs_enqueue_req(struct virtio_fs_vq *fsvq,
 	vq = fsvq->vq;
-	ret = virtqueue_add_sgs(vq, sgs, out_sgs, in_sgs, req, GFP_ATOMIC);
+	ret = virtqueue_add_sgs(vq, sgs, 1, !!in_nents, req, GFP_ATOMIC);
 	if (ret < 0) {
@@ -1558,10 +1558,8 @@ out:
 		kfree(req->argbuf);
 		req->argbuf = NULL;
 	}
-	if (sgs != stack_sgs) {
-		kfree(sgs);
+	if (sg != stack_sg)
 		kfree(sg);
-	}
 
 	return ret;
 }
