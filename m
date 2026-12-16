Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414733;
	b=TsSaKSqFOqMwwpN9eXue6NwYLONo2w+rsWvkR01s3/an6GoxIvUAlAOQWPhNZynwNf1H
	 qOh/BHtHD3kMrHSkVoF3YbUI0hSDPX4ncFs2e6qs5cWkvjot/mDAfGJ8ysLVVskaaVnoT
	 vG/k4mkfNNnUUXV0oAk8r9E15GEjNRk+0LaLvXxWHG7QJCA2PID3B+i8cXfbducvssRYl
	 WLsCHfDywebGVJl0l8TnUpb2+smJDOPov2/RXm/6cdA3t2ugpTMXoZkNEJoP/c23T82eZ
	 Mc9zioRsBIbOofrjilWQbHsA0NjhVWeFDPGrhyfeZHhNQPaDqXPiKrUodN1Pb9rkgXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414733;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=NDdzTUHmo72g5RJH+FYiORBaHzD3WNghny7/DnDqqTo=;
	b=MiQGwO70qUkpbqY9yCikwdvTHmW5y11B8u/icJosmlI1pmDQownWdZCD9iCgf5zPPXw6
	 KIABmR2AxoD0KRYKpqVGpMtre7iNh7RJW50c4DTUFaC38nM7jzvpCBotMk73PPJlv+j14
	 Yo1bt/aSGl1gWQO8IPrDsHCtI6ZpGKNZUtSIHThDsua5TqymXXCqq6DgqhfrThlFe5/RY
	 7JrNi903RYRzHysipSfCl+g3odZcC7L7BmAv/GzF31+ydXJ4UnA9NqcUkwTMpQfrpgsQi
	 qECA8q9O2sXWRYSh4XKQd6fKE0fckzJXGMY0hqgDNvJnu85JqW3Vg6LdCxsqlT0Vuew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=uLlohWCa;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2249E606A333
	for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 09:52:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2249E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=uLlohWCa
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-492690dd5daso1366227f8f.1
        for <virtualization@lists.linux.dev>; Wed, 16 Dec 2026 01:52:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797414731; x=1798019531; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NDdzTUHmo72g5RJH+FYiORBaHzD3WNghny7/DnDqqTo=;
        b=uLlohWCauRm52bNfcp/TSwSyXWrShd+pWWRItoRZT/o/k+qeEh3pcBjdkse4c8iXjI
         FNFQyRJvMpJAC4Wj0Mz0nK8Qy96hSXmqdg1U54zAtFjK6HfuUB4hzDrznxUk73RFDYXa
         LsZ35T1S14ABaOr/74FW8C+Jm2VunkwhK9AvQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414731; x=1798019531;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NDdzTUHmo72g5RJH+FYiORBaHzD3WNghny7/DnDqqTo=;
        b=ND1E94gDwBambS7Jro0Xi6Iv18da/f9tClgAYWWb8jjLt3G88N6ZtOyiGaA0PZu9t6
         7Keec+WQDjA+bQKCWWLUfUbi9Rl42DchhN51IU9zlhqGr04/FEmmrgy+hgz0/vEJb6ov
         151fnomb1nHtcxiZvnmJXCwWzI/1TmN3GXgkV9YXMTPWZIl5qOjpFoGB0ayrH7KpAig+
         bGtMwcr1xdXXrS9cEmsDK729wgBe7ktNW1UK3U7GkUYBPTBFGl/iygfFI988xiM4Ydxw
         HQQgAltxHLswvYxDPQAK1WSujR9gqD6D4IiNIjEUHAU8/AmbPue1EErpS4KpD6/L7FCC
         D88A==
X-Forwarded-Encrypted: i=1; AL+hErFxxpJQ6NXdAw6IBE9LxdSh5BybNsUFbxK0wZt0/uXjEvhaZnfechF1u2DpR8fyzkvBSlBI8QPpWEdlKz4Eug==@lists.linux.dev
X-Gm-Message-State: AB4q+uH8jsK+qSDdYFM6yLYZhEE5g6Au3WD/8/ft3YBZgZ5p365IRsTf
	I0sclVwiX48cSzmNFwdzUdNeTM4LezCf4f+20z8EFDe16lTpeatCAuBHYOZOzGo4o0U=
X-Gm-Gg: AZFdTZdackeVbwryXfrIs/gpPJu+dmuVoLiHIEs9YncUJ8Wk3SgIvYVzcvJKBMM3Uu6
	JNoa+u3qNT8yhNtbN0US70vy7ajyakq+WisKQvcirZ7EXM8zzSKUfiVCr64zqB83TlbOM4Kn6wI
	68xqOdeknCHErIo5itSpIIDJaO6qi1qtSj+0r9HYnrNE1W5mfDqtnETgxGVKyhh7v9V6I3kIlRe
	Yn3Hm3V5P41FA1Ww3Np0+ksT6CUYR9vxzsP79kRNWHqPdPceBPW6rEsdzubMeclGiaK3TiGs9/C
	BuxXDkbZjRpLblRoJwZP0oMO4M/GspHdv8f09gbDQBpjYNvrrRmerd1tDS6ohkijlykk58XtEXw
	qXykYnmXpak/gVinyxsRmN2Qxf3++060pemI57oU4GrlgURjzSH38waLo0J8No4dW0wz84BAXC7
	ZDyIQ3hxuw0UyM+6NuP5L8ExjHfGc2NiJRvQzebT4CNVEj5GHRbHiqbFje81NFmx9SE1ZdCzuaS
	J6AbsCAszNg5bm1CIqsZu/RL8XGKGYsQQhimmwfO9MZq12mnCZTj7FCdiqbrEQCLcxTT2O7Jl5W
	+DEsvFgGW/UfI6hFpZRdBQnewKKZaD+cBkONBoNxUtyAfHjvLazjJTIPWS2CndHrW4t32ADFJBy
	33NqNDeFnYYdx7oJzlgZPtn75n19njnfqGasAqA61Xhza/FeDDfmCX7OM/GzDuGzCq6idnG1AWD
	sNkLc6utFF/5pLRbptZWiHF3CkYVf0v2hTo7a7yxme3gv++kQfMM49P+HgiOxnHcai6bMAkghX/
	Twp/6S/o8AUyJbX+VQ8FoDHTz50pMWHOlz6t7xuR80rGvUWi8S9BC1iQX20+qp0QQ==
X-Received: by 2002:a05:6000:388:b0:492:ac00:b3b7 with SMTP id ffacd0b85a97d-4ea7e8f82e5mr3061084f8f.27.1797414731482;
        Wed, 16 Dec 2026 01:52:11 -0800 (PST)
Received: from localhost (host-87-1-29-97.retail.telecomitalia.it. [87.1.29.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4654905f8f.40.2026.12.16.01.52.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:52:10 -0800 (PST)
Date: Wed, 16 Dec 2026 09:52:09 +0000
Message-ID: <1a943c2043cb8298f7394e2cec553f994bad8d70.1797414657.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH] virtiofs: don't allocate with __GFP_NOFAIL when reclaim sends
 a FORGET
To: Miklos Szeredi <miklos@szeredi.hu>,
    German Maglione <gmaglione@redhat.com>,
    Vivek Goyal <vgoyal@redhat.com>,
    Stefan Hajnoczi <stefanha@redhat.com>
Cc: =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
    fuse-devel@lists.linux.dev,
    virtualization@lists.linux.dev,
    linux-fsdevel@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    liwang@kylinos.cn,
    kernel-team@meta.com
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

While running memory pressure tests in VMs with a virtiofs root for
another series, I saw this warning from both kswapd and direct reclaim:

    WARNING: mm/page_alloc.c:4837 at __alloc_frozen_pages_noprof+0x1766/0x1900, CPU#1: sh/3712
    Call Trace:
     new_slab+0x1e7/0x2d0
     refill_objects+0xdf/0x2f0
     __pcs_replace_empty_main+0x215/0x430
     __kmalloc_cache_noprof+0x330/0x380
     virtio_fs_send_forget+0x39/0x90
     evict+0x133/0x2e0
     dentry_kill+0x99/0x330
     shrink_dentry_list+0x87/0xf0
     prune_dcache_sb+0x59/0x80
     super_cache_scan+0x17b/0x200
     shrink_slab+0x209/0x4a0
     shrink_node+0x29a/0x6b0
     do_try_to_free_pages+0xc0/0x3f0
     try_to_free_pages+0xe5/0x200

I reproduced this in a guest by looking up about 200k files on the
virtiofs root, then growing a SCHED_FIFO task's anonymous memory with a
SCHED_FIFO spinner on another CPU, so that the hiprio completion work
runs late and FORGETs pile up.

The reason is that virtio_fs_send_forget() allocates the FORGET request
with GFP_NOFS | __GFP_NOFAIL, and the dcache shrinker gets there through
fuse_evict_inode(). Reclaim runs with PF_MEMALLOC, so once the reserves
are empty that allocation can't reclaim anything itself and can only
loop until someone else frees memory.

Let's allocate the request without __GFP_NOFAIL, and if that fails, hand
the link to the hiprio dispatch worker.

Fixes: a62a8ef9d97d ("virtio-fs: add virtiofs filesystem")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 fs/fuse/virtio_fs.c | 66 ++++++++++++++++++++++++++++++++++-----------
 1 file changed, 51 insertions(+), 15 deletions(-)

diff --git a/fs/fuse/virtio_fs.c b/fs/fuse/virtio_fs.c
index 6ddb2f181a16..f6d5d6914224 100644
--- a/fs/fuse/virtio_fs.c
+++ b/fs/fuse/virtio_fs.c
@@ -52,6 +52,7 @@ struct virtio_fs_vq {
 	struct work_struct done_work;
 	struct list_head queued_reqs;
 	struct list_head end_reqs;	/* End these requests */
+	struct fuse_forget_link *deferred_forgets; /* Left to dispatch_work */
 	struct work_struct dispatch_work;
 	struct fuse_dev *fud;
 	bool connected;
@@ -609,6 +610,22 @@ static void virtio_fs_request_dispatch_work(struct work_struct *work)
 	}
 }
 
+static void virtio_fs_init_forget(struct virtio_fs_forget *forget,
+				  struct fuse_forget_link *link, u64 unique)
+{
+	struct virtio_fs_forget_req *req = &forget->req;
+
+	req->ih = (struct fuse_in_header){
+		.opcode = FUSE_FORGET,
+		.nodeid = link->forget_one.nodeid,
+		.unique = unique,
+		.len = sizeof(*req),
+	};
+	req->arg = (struct fuse_forget_in){
+		.nlookup = link->forget_one.nlookup,
+	};
+}
+
 /*
  * Returns 1 if queue is full and sender should wait a bit before sending
  * next request, 0 otherwise.
@@ -673,9 +690,27 @@ out:
 static void virtio_fs_hiprio_dispatch_work(struct work_struct *work)
 {
 	struct virtio_fs_forget *forget;
+	struct fuse_forget_link *link, *next;
 	struct virtio_fs_vq *fsvq = container_of(work, struct virtio_fs_vq,
 						 dispatch_work);
 	pr_debug("virtio-fs: worker %s called.\n", __func__);
+
+	spin_lock(&fsvq->lock);
+	link = fsvq->deferred_forgets;
+	fsvq->deferred_forgets = NULL;
+	spin_unlock(&fsvq->lock);
+
+	for (; link; link = next) {
+		next = link->next;
+		forget = kmalloc_obj(*forget, GFP_NOFS | __GFP_NOFAIL);
+		virtio_fs_init_forget(forget, link,
+				      fuse_get_unique(&fsvq->fud->chan->iq));
+		kfree(link);
+		spin_lock(&fsvq->lock);
+		list_add_tail(&forget->list, &fsvq->queued_reqs);
+		spin_unlock(&fsvq->lock);
+	}
+
 	while (1) {
 		spin_lock(&fsvq->lock);
 		forget = list_first_entry_or_null(&fsvq->queued_reqs,
@@ -1299,25 +1334,26 @@ static struct virtio_driver virtio_fs_driver = {
 static void virtio_fs_send_forget(struct fuse_iqueue *fiq, struct fuse_forget_link *link)
 {
 	struct virtio_fs_forget *forget;
-	struct virtio_fs_forget_req *req;
 	struct virtio_fs *fs = fiq->priv;
 	struct virtio_fs_vq *fsvq = &fs->vqs[VQ_HIPRIO];
-	u64 unique = fuse_get_unique(fiq);
-
-	/* Allocate a buffer for the request */
-	forget = kmalloc_obj(*forget, GFP_NOFS | __GFP_NOFAIL);
-	req = &forget->req;
 
-	req->ih = (struct fuse_in_header){
-		.opcode = FUSE_FORGET,
-		.nodeid = link->forget_one.nodeid,
-		.unique = unique,
-		.len = sizeof(*req),
-	};
-	req->arg = (struct fuse_forget_in){
-		.nlookup = link->forget_one.nlookup,
-	};
+	forget = kmalloc_obj(*forget, GFP_NOFS | __GFP_NOWARN);
+	if (!forget) {
+		spin_lock(&fsvq->lock);
+		if (!fsvq->connected) {
+			spin_unlock(&fsvq->lock);
+			kfree(link);
+			return;
+		}
+		link->next = fsvq->deferred_forgets;
+		fsvq->deferred_forgets = link;
+		inc_in_flight_req(fsvq);
+		schedule_work(&fsvq->dispatch_work);
+		spin_unlock(&fsvq->lock);
+		return;
+	}
 
+	virtio_fs_init_forget(forget, link, fuse_get_unique(fiq));
 	send_forget_request(fsvq, forget, false);
 	kfree(link);
 }

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.56.1

