Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136678;
	b=1NUQCvCukVnR25CIJ4hlqY+P8eNcgF7Ou/T0oSJOc5WdgmlQDDwwvsIxvjDIbqZOENol
	 tPJNl8ifa+9OaykJlOfrUENMSkbq6cF1UMaeMv+Ia00Rxz95lStSsRdvfRnYFOKC68S7i
	 QkAKscWoIqwx2fhZkjmUolBT5SdHkwjpC+LazFOQopr2dZvr3hKfj9k7UcS5u/2OCBuV3
	 5jHztEZM5TRHhZ9MgMrmVs+xC0VszCTZ+oZBBZACbJrxgvnxCJPC1GzZYN9hSNtmNJ3Fz
	 FK6TU1VBNoimB2uhXZOhtuTY8CiaG88GajeQnwLJs6idtC7qCgGLDQwcUcAG/7KfM7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136678;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=3CkRdn7pqmIUov4glZxvgilZLocm0oTDbNUGWK3g4t0=;
	b=rpC1Co041B4Qg+QozRKC1tRw0f5BIAXB9G2rXBKWFbP4T17IcFCuWwDLcJSYgZc0qASw
	 IU0DtpZSQWlLGekpGAGrRBASqTGIvRT8qFecYQGCUMsqWDT8O8U5Y0TnUqQazuzLQ5ALL
	 329FXC0mD/qUv0xnPSqLCNZNUb/H0gB2Q5egTI4+xr+ei/lC/4/8N2ooouC3vm23D0Nmr
	 wHgEOdW77gG3dLfIUfenVh2ICS5n4jC3UM4XcTSZuFrrB8GDDU9NmAbQ2DqkTaYep2oG9
	 sePyEv4UcWJsNHZa70p/lUISRnpUm5kfJ1LxBlLUJ12sXgdUP2XS9IwmG7Dh2h/vgvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gJ1S25OD;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A841606A327
	for <virtualization@lists.linux.dev>; Tue,  1 Dec 2026 14:51:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A841606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gJ1S25OD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796136676;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3CkRdn7pqmIUov4glZxvgilZLocm0oTDbNUGWK3g4t0=;
	b=gJ1S25OD1a+b7nrudWBv0dEnj7q4pMsd0Avf+FADtFlMJvnG4LvDnBCNcD5XkxQqaqto+T
	yR8xClVvQuXCipiXoaaLFaOvfNmM6O9ygVoNfk3Y5dOPuuMQHgTPW9N9hs7xJ/5wwfUz6i
	WyTzBZ/ZkuIr/cMoqHfei9jt9gfyPUo=
X-MC-Rep: binary re single
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-490-aomkQEmPO0SkKSC2sxZqBA-1; Tue, 1 Dec 2026 14:51:14 +0000
X-MC-Unique: aomkQEmPO0SkKSC2sxZqBA-1
X-Mimecast-MFC-AGG-ID: aomkQEmPO0SkKSC2sxZqBA_1796136673
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bb818d8dcfso59849595e9.3
        for <virtualization@lists.linux.dev>; Tue, 01 Dec 2026 06:51:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136673; x=1796741473;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3CkRdn7pqmIUov4glZxvgilZLocm0oTDbNUGWK3g4t0=;
        b=ZwWcpnXUzK9G6zjGHyf/u3GF9bJtScL19oZHLgwUPWMb9XtKghJiqLhl2OpbwTigZE
         5nCjOzg13fpJXnCCq1ARNsnPPtSJSVhSFjLKc+TZvnpLIaAEMSHUrvhENt9x6bzSqIgd
         HlCW0ztwc4nR1Jq34iNrjfsBjyyR2NstOnqh8QJhq4Ykf3S65RK5NfTDAl/BtpceNTgR
         ONrAGGvoGqRm0xRoCj9usDNMenbTElc31ilB4L+Abzz8wI23RPsic5lBwu8BcxEdoxnZ
         9gav8+LhK5Xw1HYI25FGQ+uKJnhJbe0qfdJekLHCav/yPTrPuK3P8U2Bf5KPRUS9wE9u
         5wpg==
X-Forwarded-Encrypted: i=1; AL+hErF+yMsKSXYAG7eZ4XQejV6as2BPJZJt4lKN/Q9/PEGNpt4udwO1DshOdBRnkuxQcX/kBxMSVvZqQLufZ4txXw==@lists.linux.dev
X-Gm-Message-State: APuU4Z/2/URmPloxYG1aMVGXhhOZWQzGPPTPcbsuQ8sJutpqlV8tiehV
	RXd+8rvN5XosZFd5uKL8stKvFWHi6YwTV8tlkxvETd7WWb5reIoJLtGqCeOaDYcI+LAu7mq3RvS
	lNkRoCIip269lIdn75kk+7lQ+KXAeodqUUAUdlhZSxjFRT0SA6p+rtZ7tbDMdHri6r7IZIAYF2u
	wy
X-Gm-Gg: AZFdTZenPA/ucII9EBQu+pUVzJadNHXriA2GTXYZjjyEmgXBWPx+uTVBpAHoXPtpwN9
	+Sfrn4sJmtKnF8JLla1erhSO1IhZgl2KuT67vXmXpRZ+GBI47+K42vtskQfSdawgZvbk9SdYJH4
	bal/SpRPc+Z4lPvgaikCtKcdhNzMJ7Ic7hbjRty6wGVJFRdLAxYkKJtZ2Q+e7NzyCROILQyX6mT
	BaZTFO9AybM+zbDnzLrnI+WNSHIcJdwvjj4StDsS9qRL7I+gX6g/KBeWm8WfFKLw9MpylzzFgpc
	KDUFCh1r39XUSzWX1In8fRAzcHSdc1aX8Iuwm/CnER6JNfZEQUTEO5UPY+QABJWn+McngnkcRdt
	Jms19zDnfS94g8SFrBiOsrE6BE66vmHJIFAPrLUNoAIBZHWfUJTR5FHr7Y+3KinOuyuuZeZVyOH
	UePgTpUKmtROi0yQ==
X-Received: by 2002:a05:600c:a317:b0:4bb:a5f1:fb56 with SMTP id 5b1f17b1804b1-4bba5f20897mr379859915e9.26.1796136672791;
        Tue, 01 Dec 2026 06:51:12 -0800 (PST)
X-Received: by 2002:a05:600c:a317:b0:4bb:a5f1:fb56 with SMTP id 5b1f17b1804b1-4bba5f20897mr379859245e9.26.1796136672267;
        Tue, 01 Dec 2026 06:51:12 -0800 (PST)
Received: from sgarzare-redhat (ip190-139-192-82.pool-bba.aruba.it. [82.192.139.190])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853ca452sm969084525e9.15.2026.12.01.06.51.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:51:10 -0800 (PST)
Date: Tue, 1 Dec 2026 15:51:00 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Nguyen Dinh Phi <phind.uet@gmail.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>, 
	Bobby Eshleman <bobbyeshleman@meta.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, 
	Asias He <asias@redhat.com>, kvm@vger.kernel.org, virtualization@lists.linux.dev, 
	netdev@vger.kernel.org
Subject: Re: [PATCH net v2] vhost/vsock: annotate lockless accesses to
 guest_cid
Message-ID: <aw7deeip4wXbZ14Z@sgarzare-redhat>
References: <20261129050514.1278990-1-phind.uet@gmail.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261129050514.1278990-1-phind.uet@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: JlYNcrb6ru-OB0M9HRCR6UUBp6FiuQQIHvxcm8wF2cQ_1796136673
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline

On Sun, Nov 29, 2026 at 01:05:12PM +0800, Nguyen Dinh Phi wrote:
>vhost_vsock.guest_cid is written by vhost_vsock_set_cid() under
>vhost_vsock_mutex, but it is also read without that mutex in
>vhost_vsock_handle_tx_kick(), and vhost_vsock_get().
>
>KCSAN will report data-race if we issue VHOST_VSOCK_SET_GUEST_CID
>ioctl while the device has TX traffic. For example:
>
>  write to 0xffff88810f1596ac of 4 bytes by task 7914 on cpu 1:
>   vhost_vsock_dev_ioctl+0x25f/0x720
>   __x64_sys_ioctl+0xc2/0x110
>   x64_sys_call+0x299/0x20a0
>   do_syscall_64+0xc9/0x510
>   entry_SYSCALL_64_after_hwframe+0x76/0x7e
>
>  read to 0xffff88810f1596ac of 4 bytes by task 7910 on cpu 3:
>   vhost_vsock_handle_tx_kick+0x41b/0x740
>   vhost_run_work_list+0x97/0xc0
>   vhost_task_fn+0x98/0x1f0
>   ret_from_fork+0x2e2/0x3c0
>   ret_from_fork_asm+0x1a/0x30
>
>  value changed: 0x0000004d -> 0x00000032
>
>This is a concurrent data race under the Linux kernel memory model, as
>guest_cid can change while lockless readers access it. It does not cause
>incorrect behavior, though: each reader loads the CID once and works
>safely with either the old or the new value, making the outcome
>equivalent to the read occurring just before or just after the ioctl.

So should this be sent to net-next if it's not fixing an issue, but just 
as cleanup?

Anyway, I'm not asking that for now, let's wait for net maintainers.

The changes are okay:

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>

>
>Annotate the store with WRITE_ONCE() and the two lockless loads with
>READ_ONCE(). This also guards against compiler re-fetching or tearing
>if the surrounding code is refactored in the future.
>
>Fixes: 433fc58e6bf2 ("VSOCK: Introduce vhost_vsock.ko")
>Signed-off-by: Nguyen Dinh Phi <phind.uet@gmail.com>
>---
>Changes in v2:
>- Document that READ_ONCE()/WRITE_ONCE() are preferred over data_race()
>  to guard against problems if the code is refactored.
>- Add a comment at the store in vhost_vsock_set_cid().
>v1: https://lore.kernel.org/netdev/20261117164916.2332953-1-phind.uet@gmail.com/
>
> drivers/vhost/vsock.c | 10 +++++++---
> 1 file changed, 7 insertions(+), 3 deletions(-)
>
>diff --git a/drivers/vhost/vsock.c b/drivers/vhost/vsock.c
>index 3de1f1920717..03a3b833640d 100644
>--- a/drivers/vhost/vsock.c
>+++ b/drivers/vhost/vsock.c
>@@ -78,7 +78,7 @@ static struct vhost_vsock *vhost_vsock_get(u32 guest_cid, struct net *net)
>
> 	hash_for_each_possible_rcu(vhost_vsock_hash, vsock, hash, guest_cid,
> 				   lockdep_is_held(&vhost_vsock_mutex)) {
>-		u32 other_cid = vsock->guest_cid;
>+		u32 other_cid = READ_ONCE(vsock->guest_cid);
>
> 		/* Skip instances that have no CID yet */
> 		if (other_cid == 0)
>@@ -572,7 +572,7 @@ static void vhost_vsock_handle_tx_kick(struct vhost_work *work)
> 		hdr = virtio_vsock_hdr(skb);
>
> 		/* Only accept correctly addressed packets */
>-		if (le64_to_cpu(hdr->src_cid) == vsock->guest_cid &&
>+		if (le64_to_cpu(hdr->src_cid) == READ_ONCE(vsock->guest_cid) &&
> 		    le64_to_cpu(hdr->dst_cid) ==
> 		    vhost_transport_get_local_cid())
> 			virtio_transport_recv_pkt(&vhost_transport, skb,
>@@ -859,7 +859,11 @@ static int vhost_vsock_set_cid(struct vhost_vsock *vsock, u64 guest_cid)
> 	if (vsock->guest_cid)
> 		hash_del_rcu(&vsock->hash);
>
>-	vsock->guest_cid = guest_cid;
>+	/* Read locklessly by vhost_vsock_get() and the TX kick handler, keep
>+	 * both sides marked so a reader can't tear or re-fetch it if the code
>+	 * is refactored.
>+	 */
>+	WRITE_ONCE(vsock->guest_cid, guest_cid);
> 	hash_add_rcu(vhost_vsock_hash, &vsock->hash, vsock->guest_cid);
> 	mutex_unlock(&vhost_vsock_mutex);
>
>-- 
>2.53.0
>
>
