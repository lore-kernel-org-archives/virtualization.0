Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288130;
	b=VZkm/e/K7hkjcJm8OxfPsTlppKTbzPX17O3FP5hbm8/wp2pYsn5EmNMRIXz2VSeR7RJD
	 BXBIApif9se875DLAftMYF4BT3cpUwMGbIzGJAOSuuNtUfYG5wFsHJnXVCe88pIRws/dh
	 OaKq3P0nnbl0Nx9ntFo0xofymijAOAoxnBbFORnOIiqURrkr9GjfZiBvK2EcnojY3g5WI
	 JQm3/c1yu2+DkxIyp8AmFOCB1/iHQvSkqUYRrdohq7ea+/lVvwC7oMcd1GC+bulTY2qey
	 zqSeYMUelemlnG22cJbm5RBHDNS7BXvQ9Bh78ZqW/GSU1r886Ej5FrHVbOk2MJA5vuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288130;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=VsNZBYvp21b5gbEc+htPk0AgCqld86jaQop2cXYxmaQ=;
	b=UYehVIMj8gIyR6jpQH6TKnxt9PtfeoZ+tfTCjW1nOLzanVuLWgiRUFSiTkbJc0I7wSBI
	 0bauzndKz9Aoysn2NKZZC+VgAkKZNWMV+IfayM3MqKv6xOH8+gOSf2rRMTpukV+rPPHvV
	 T9PqF/6ddMMksFmEMWDT9DdpsDfn7gNRKTW1oCpsqL9hcP4CQnEtRY13dLdwzgZ6M0nmD
	 A+W/9bS4FN//6n5c5jXuM8kXII/PczSO/ulkOgiQPuZnJlue8okH2w1DHK6J6cT9Dt6Xf
	 /tF+EYjZcYAUByJ5j5O9C1FY/UK3tTEfnzbcP4S+LxxtnqavWdUn6W0D7M8mLppY5jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DKBvnK8s;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EDB0606A32D
	for <virtualization@lists.linux.dev>; Thu,  3 Dec 2026 08:55:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EDB0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DKBvnK8s
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796288128;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=VsNZBYvp21b5gbEc+htPk0AgCqld86jaQop2cXYxmaQ=;
	b=DKBvnK8sN3n31mWLlPpYTkY/OWKimP7ngF2K8lg2iyfLWBbt0+Iy30uL0iH8gTrsb05K6T
	kRyaNJQcs0txB/TINB5MC7+DemwjHpyCg+UfXhhNU4fP/SiLZha+QzL5sdhgPBvwWHy4gq
	kC/qTpqxvCCBwfmYDmuaHfnPtD8Ue5Q=
X-MC-Rep: binary re single
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-363-v1CIh6V2PWGS9FCFfaV1Xg-1; Thu, 3 Dec 2026 08:55:26 +0000
X-MC-Unique: v1CIh6V2PWGS9FCFfaV1Xg-1
X-Mimecast-MFC-AGG-ID: v1CIh6V2PWGS9FCFfaV1Xg_1796288125
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4a35e1d2dddso113923005e9.0
        for <virtualization@lists.linux.dev>; Thu, 03 Dec 2026 00:55:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796288125; x=1796892925;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VsNZBYvp21b5gbEc+htPk0AgCqld86jaQop2cXYxmaQ=;
        b=h2UhyH+ED039f3W4RctWotwhhMVgvJ4ngzJD0FERk1fDKz3tXF/trACaQ18CnflcCC
         DS4dPLmoAFHlbygSNu6HkH7/d+lfhLMLT/6JaURi6epvDU0D8pCXkiOPo65b046IoVac
         5a9MXXkQHW89demmyayi6ORECXb+kWtZF9b04mg4NEWFTG78AQmD13FRg3vyYE94aCss
         iQX77di4k2gWPJQsy9c1qM++phtu5VaPCtKxwM8RzoD2ZtCl9jVp9Q74/STOgK6SEQIU
         Ou8EdzlNT46pEQ+fb0ZkH0+tttPUavBFMbsqjcdENo5K3FbHjm9BUYsSX0viGK5lPFXl
         Mq/Q==
X-Forwarded-Encrypted: i=1; AL+hErFIcSwtud4ZLuZrTsMgC5zBhA26VVaL6zW/TbVCy944PPw2DQX/bJzS8/F9kYCluOAHC0evCe4Y+PrrMqyy6w==@lists.linux.dev
X-Gm-Message-State: APuU4Z9i+kE89ZzcCTsVkWsxvjFXHHvFvjqdDAXzZfnJbO/qLLetra+P
	yo1YvZpeEOlJHJuvzLefISpvuA7rLUbzITokidQg1PUUkNDF8s0/Xv1IGevOFCxNI8RqlL0jOPZ
	3CwkXDCybYz5oWBmcCyKlh8Rrz4o2i0WgHixF6e+dMTVxKu1omeH5XbuIdNEUJprRJ6n2
X-Gm-Gg: AZFdTZdGRQ6zRtJPnoefdgsfR6c+P1iJdqiBYYcxtcttJAU/ywpZg3AT23RQrPEiGK3
	KlkqLcM51fagV8v3VAg8HG/TFOBVvb4rJXDF/tkqiT4aNFdhvr2Q0yQ31UTFKPy61WbzpbMcKaC
	FOjFnIoG0peZVYplp8XOkjtLphXkMpALIAjnyB9Jk2KrYb78bP7NwnnpVfL+B7Dxj1ep91L9FcZ
	k/vXlpvDKyTX1E0kQ+4FJy8QeByJdU04xhjaFdTIzm37U6n6Sb1Hus850B25CuZppXw0YybLpji
	2HLgBqTN6xY8JEqMbnGw9wUaWIo1SKEWeMnSxnnI49GQoqk2LtneJColzRImdXxB7EXQcvMu517
	ouNgjPXX08uscnnc0eUEU/IbUOoTJDt8hryjDIFdd2w==
X-Received: by 2002:a05:600c:1d29:b0:4a9:2a92:231f with SMTP id 5b1f17b1804b1-4bb88804d4dmr876337715e9.7.1796288124813;
        Thu, 03 Dec 2026 00:55:24 -0800 (PST)
X-Received: by 2002:a05:600c:1d29:b0:4a9:2a92:231f with SMTP id 5b1f17b1804b1-4bb88804d4dmr876337155e9.7.1796288124265;
        Thu, 03 Dec 2026 00:55:24 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:153a:4c00:6468:7acf:febf:a046])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe48sm76380506f8f.23.2026.12.03.00.55.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:55:23 -0800 (PST)
Date: Thu, 3 Dec 2026 03:55:20 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: fadouse@pm.me
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Linfeng Sun <linfeng.sun.dev@gmail.com>,
	Fang Xieyan <fangxy@xiaopeng.com>, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] vhost: mask the in-order used-ring log cursor
Message-ID: <20261203035348-mutt-send-email-mst@kernel.org>
References: <20261122-b4-06-vhost-in-order-log-oob-v1-35efdba8fbab-v1-1-fc1253d60351@pm.me>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261122-b4-06-vhost-in-order-log-oob-v1-35efdba8fbab-v1-1-fc1253d60351@pm.me>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: iiINjotxmDCV8Trqql-UrOso3gqIvUzvVxap2f2ze8U_1796288125
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Sun, Nov 22, 2026 at 09:19:07PM +0800, YanXin Li via B4 Relay wrote:
> From: YanXin Li <fadouse@pm.me>
> 
> vhost_add_used_n_in_order() plays the batch of used-ring writes back a
> second time for dirty logging.  Commit e244725e86be ("vhost: fix used
> ring index wrap in vhost_add_used_n_in_order") masked the index in the
> descriptor-publishing loop.  The dirty-logging loop introduced by
> bfcde6b64769 still uses the single-subtraction form
> 
>     next = start + nheads[i];
>     if (next >= vq->num)
>         next -= vq->num;
> 
> If the guest refills the available ring while get_rx_bufs() collects
> one mergeable-RX packet, that packet can consume more heads than
> vq->num.  get_rx_bufs() permits up to UIO_MAXIOV = 1024 descriptor
> chains in one call, so a single subtraction is not enough.  For
> vq->num = 32, last_used_idx = 0 and nheads[0] = 64, next becomes
> 64 - 32 = 32, which is still equal to vq->num and out of bounds.  The
> next iteration then logs
> 
>     used = vq->used->ring + 32;
>     log_used(vq, 4 + 32 * 8, 8);
> 
> which starts past the end of the 260-byte ring body (4 + 32 * 8).
> For a used ring placed inside page 7 at guest address 0x7ef8 (so the
> entire 262-byte ring occupies [0x7ef8, 0x7ffe) and
> vq_log_used_access_ok() validates only log_base[0]), log_used()
> marks [0x7ffc, 0x8004) as dirty.  log_write() then sets a bit in
> log_base[1] for page 8, past the single validated byte.  On a
> vhost-net RX queue configured with VIRTIO_F_IN_ORDER,
> VIRTIO_NET_F_MRG_RXBUF,
> VHOST_F_LOG_ALL, VHOST_VRING_F_LOG, vq->num = 32, and
> log_guest_addr = 0x7ef8, delivering one 8 KiB frame consuming 64
> mergeable buffers followed by one 1-buffer frame in the same
> count = 2 flush writes
> 
>     log_base[1] = 0x01
> 
> where log_base[0] = 0x80 is the only byte the kernel was entitled to
> touch.  A guest attached to a vhost-net backend with dirty-page
> logging enabled (for example during live migration) and a small RX
> ring can therefore corrupt dirty-log bitmap memory that the VMM owns
> outside the region registered for this ring.
> 
> Wrap the logging loop index the same way the first loop does:
> 
>     next = (start + nheads[i]) & (vq->num - 1);
> 
> vhost_vring_set_num() already enforces that vq->num is a nonzero
> power of two, so this is well defined for every accepted ring size.
> The coalescing invariant is preserved: if a run is not flushed,
> next == start + 1.  When start == vq->num - 1, start + 1 == vq->num,
> whereas the masked next is always less than vq->num.  The run is
> therefore flushed before the cursor wraps.
> With this change the same vhost-net configuration publishes
> used->idx = 65 and confines the dirty log to log_base[0] = 0x80,
> leaving log_base[1] = 0x00.  The mask keeps next in [0, vq->num) for
> every accepted power-of-two ring size.  As a bounded cross-check of
> the index arithmetic, a Z3 model over ring sizes {1, 2, 4, 8, 16, 32}
> and buffer counts in [1, 64] finds an out-of-range result for the old
> subtraction (vq->num = 16, start = 15, nheads = 17) and none for the
> mask within those bounds.
> 
> Runtime verification and fix validation were performed in an x86-64
> QEMU/KVM guest running mainline after v7.4-rc3, with Generic KASAN,
> UBSAN, lockdep, and DEBUG_OBJECTS.
> 
> Fixes: bfcde6b64769 ("vhost: fix dirty logging for in-order used ring entries")
> Cc: stable@vger.kernel.org
> Signed-off-by: YanXin Li <fadouse@pm.me>


vhost: reject used ring batches larger than the ring


is in stable now, and seems to be the most comprehensive way to address
this class of issues.


Could you pls confirm it addresses this problem?


> ---
>  drivers/vhost/vhost.c | 4 +---
>  1 file changed, 1 insertion(+), 3 deletions(-)
> 
> diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
> index dc973287567..80b887e1511 100644
> --- a/drivers/vhost/vhost.c
> +++ b/drivers/vhost/vhost.c
> @@ -3206,9 +3206,7 @@ static int vhost_add_used_n_in_order(struct vhost_virtqueue *vq,
>  				log_start = start;
>  			log_count++;
>  
> -			next = start + nheads[i];
> -			if (next >= vq->num)
> -				next -= vq->num;
> +			next = (start + nheads[i]) & (vq->num - 1);
>  			if (i + 1 == count || next != start + 1) {
>  				used = vq->used->ring + log_start;
>  				log_used(vq,
> 
> ---
> base-commit: c44104f3642da720164042623e4832836aefdd8e
> change-id: 20261122-b4-06-vhost-in-order-log-oob-v1-35efdba8fbab-43734ad10f0a
> 
> Best regards,
> --  
> YanXin Li <fadouse@pm.me>
> 
