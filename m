Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202406;
	b=4ZKYDQHUBaFLsGA3FmDKNVqjEZCgEM8rA5PicoGaNodhFuJeIWRGmX02AWKzOoXA7tG4
	 KftmzFabrtm07vuQatply3WzV2u229wDvktsp8vtZ+H93mS/8z7MgGieHsh2o0o5k5Tye
	 J64jPui1CSQpu7aM42lltJOBptzzjEg1C9d+xBdvAemZr/qcmx3go0rPq5v9027FwCJzH
	 /c1TxE2QU53L6R0Vo0yDWaF+RTk2zJ4TTBaQuzhJuYR2zNXzhgEsXzAITiqv46F+O1eYJ
	 7AtMR0QpXwHwzeCOaphju6wRhepepfq0mXXV7MN24jGq5IJcthqiiUi57p+cVtc0P1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202406;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=58+0OR09zcy3kXqZHHhq3ZZaT6fRes2GGWeXUfu+EJ4=;
	b=5lZ5F6O4xY8Jv62+Fj4KEBMlkybMecu3O1dtkplvZ66DmsgTP+0wrNQaoZPZY0tRV9B/
	 aCmNQT2mb7UTS6qMoZlzQ8ZAopTweASAG3RoJCQBjBWQaZ84jzZd1BLudO+gB7099TqQG
	 I/ynXFrvi0VKxG9BEJ5stWegnq2xU9Nde5nnFBxK41VoV24RbSyqVg/RDwUI428TYFyeE
	 z8i/iJ3i6K3ERXBAY14pWZIlhqNzWuu3Z8KSU0dXLRFWD6xhe0TRJrn7pRo0pyl9BbN/e
	 ZNz6iPv0xFrBLmkE5/MVxMqwOB3wWQMKx7KO0Hx5ofZxm3/UYcCgog39bhI+9QW5Pqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=U1k2UWPS;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C546606A31A
	for <virtualization@lists.linux.dev>; Wed,  2 Dec 2026 09:06:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C546606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=U1k2UWPS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796202404;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=58+0OR09zcy3kXqZHHhq3ZZaT6fRes2GGWeXUfu+EJ4=;
	b=U1k2UWPSSVZseJVtBql6wk25SSBOcPy2EarMl7VlfUaV/akisb2FND/9A3zfhzPGbGSrcT
	SuCpL2WmNSud1gw0d9ujMuG+7sJl8uKBykwnMzikEXzjg261oV73PmapVzPWe686bF6D8+
	xq/CcYt1jw/QOwf0NUkR7/BpL7PrIbw=
X-MC-Rep: binary re single
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-399-OQvAHREgPr6oiTIc4hTh-w-1; Wed, 2 Dec 2026 09:06:42 +0000
X-MC-Unique: OQvAHREgPr6oiTIc4hTh-w-1
X-Mimecast-MFC-AGG-ID: OQvAHREgPr6oiTIc4hTh-w_1796202401
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-49d70f45b22so8132922f8f.2
        for <virtualization@lists.linux.dev>; Wed, 02 Dec 2026 01:06:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202401; x=1796807201;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=58+0OR09zcy3kXqZHHhq3ZZaT6fRes2GGWeXUfu+EJ4=;
        b=aciWMrVA3CiMW+mtS/T/DYtf8dr9AtfjuFpt1PoYELP9bYldYDyYfrRZBlnz15+FJU
         DnBUv8Qwuo814kSduiI+DdWljE6gMJUDZNB9A25VvLQQjfsH3dYjW+6Qm96DFYyEF9sN
         gjEUZwlF+m0ByXyZGKU6utV4UeTpl1VqPLWzhznsHDD1AwEAzIzK6wIPIDfGrOq++iwl
         l6JC4G8i7i7wwefYYJnK5CCqD2cEJGsz6tVeLaliCy7pz8BhzDkYvML/e57wAABS2UVr
         oUNZWhSltWJPHtBPE9PNNY/eWLFMm3mFTEuaz6L2bfiyAE9yOD/1Ff9xzRC//h9JoJic
         czCA==
X-Forwarded-Encrypted: i=1; AL+hErGfrAJrr2JuSGqhRzT3wgp7m6hygR/5HYwV6hpk4wjNp4p8Qukwx/++WNNu6U7DTSUPkx8BoT/yXVLulR6BOg==@lists.linux.dev
X-Gm-Message-State: APuU4Z+xGOIrVT64iYu5A9V8WPbXR6TnbIEVZT2E/R2e887xuAhTcwSD
	+Fr9rpUlgxeYbtvQ3Z3Ic/QYzCXoD/GLRUDe2bVfBdHXYWXxZPe1dSdj5Z8omDjuEQBCq7xqjh3
	EYpQNSBXh9cEhUI6Du/PT5HDPhmR7M5Bujl4AmSJM0zEojHlSBdAXH6080WwYj/KxzWUb
X-Gm-Gg: AZFdTZcjqjYChtJyNqhZWFJ7XlrtD5aFdmSdF9c32diMCNIfTVQ5pTsDeLAcO5V8yA2
	sZMdU5j+HJRPyz32FlEXt8V0HyXH9wxLKHJH0Ul7o5lGMa9g7lUT/e/wPxxEi0QgsKqY8qONRAC
	AdzGPkbd8uMyxNwK3/26z7fG+t+9TkbDlpbWt9HAx95K4x2Xam+oDvzBf7jE1eWcRNtomyoiPhz
	7utVIVeJTkKDSHGBB1O38eTGfEj5yQZVrsDkoRstv8A2yl1FoT04EUercMO1O1sPaZWnuyrwRYL
	ce6rZjWQU9n8T0WGXJ84bfz4CS2Zlu4vceF07qqkAxR7AkFdAoOT+GqWQq1fLKzH6Tg8kDnXmNB
	s/hTqnhjAPp+tcg/RrznDnSLfBBXpY8tbQAqDx+pKL45kdOADx/H9Kua7OG0shaSGmm1ejD7aUU
	foMVH4MkFE72Cibg==
X-Received: by 2002:a05:6000:402b:b0:4a4:f86e:d97 with SMTP id ffacd0b85a97d-4abaa976a91mr73060550f8f.1.1796202400934;
        Wed, 02 Dec 2026 01:06:40 -0800 (PST)
X-Received: by 2002:a05:6000:402b:b0:4a4:f86e:d97 with SMTP id ffacd0b85a97d-4abaa976a91mr73060509f8f.1.1796202400337;
        Wed, 02 Dec 2026 01:06:40 -0800 (PST)
Received: from sgarzare-redhat (ip190-139-192-82.pool-bba.aruba.it. [82.192.139.190])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b10b2c9sm78356058f8f.31.2026.12.02.01.06.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:06:39 -0800 (PST)
Date: Wed, 2 Dec 2026 10:06:33 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Bilal Hashim <AeeSec@126.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
	Eugenio Perez <eperezma@redhat.com>, phind.uet@gmail.com, kvm@vger.kernel.org, 
	virtualization@lists.linux.dev, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] vhost/vsock: wait for RCU grace period before
 rehashing CID
Message-ID: <aw_ahizdIqG-a7dt@sgarzare-redhat>
References: <179602872770.13688.17108715679213800277@126.com>
 <aw7fDHS1lUMOlvb2@sgarzare-redhat>
 <179614298864.2872.3567081270371906851@126.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <179614298864.2872.3567081270371906851@126.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 1mruQRaX8N6dEDC6Mj4P1iIX2x6Zr3e0uP_I1F1WV0s_1796202401
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline

On Wed, Dec 02, 2026 at 12:36:28AM +0800, Bilal Hashim wrote:
>In vhost_vsock_set_cid(), when a vhost_vsock instance already has a CID
>assigned, hash_del_rcu(&vsock->hash) is immediately followed by
>hash_add_rcu(vhost_vsock_hash, &vsock->hash, vsock->guest_cid) without
>waiting for an RCU grace period.
>
>Reusing an hlist_node that was just removed with hash_del_rcu() overwrites
>its next pointer while concurrent RCU readers in vhost_vsock_get()
>(called from vhost_transport_send_pkt(), vhost_transport_cancel_pkt(),
>vhost_vsock_reset_orphans(), etc.) may still be traversing that bucket.
>This can cause RCU readers to:
>- jump to another hash bucket or terminate early, missing unrelated active
>  vhost_vsock instances (for example causing vhost_vsock_reset_orphans()
>  to reset healthy connections or vhost_transport_send_pkt() to return
>  -ENODEV); or
>- loop indefinitely inside an RCU read-side critical section (RCU stall /
>  soft lockup) when two instances in the same bucket are repeatedly
>  rehashed via VHOST_VSOCK_SET_GUEST_CID.
>
>Fix this by returning early when the CID is unchanged and calling

Is this another optimization to be fixed in another patch?

I mean why this 2 changes should be in a single patch?

Also, this maybe can be combined when we check `other`, I mean something 
like this:

	mutex_lock(&vhost_vsock_mutex);
	other = vhost_vsock_get(guest_cid, vsock->net);
	if (other) {
                 int ret = other == vsock ? 0 : -EADDRINUSE;

                 mutex_unlock(&vhost_vsock_mutex);
                 return ret;
         }

But again, this should go in another patch IMHO.

>synchronize_rcu() after hash_del_rcu() before modifying vsock->guest_cid
>and re-inserting into vhost_vsock_hash.
>
>Found by manual code inspection.

Since you just ignored me on v1:

mmm, really, it seems related to 
https://lore.kernel.org/all/sashiko-outbox-222286@kernel.org/
no?

>
>Fixes: 834e772c8db0 ("vhost/vsock: fix use-after-free in network stack callers")
>Cc: stable@vger.kernel.org
>Signed-off-by: Bilal Hashim <AeeSec@126.com>
>---
>Changes in v2:
>- Drop READ_ONCE()/WRITE_ONCE() changes on vsock->guest_cid, which are
>  already addressed separately by Nguyen's patch (thanks to Stefano
>  Garzarella for pointing this out).
>- Update Fixes: tag to 834e772c8db0 ("vhost/vsock: fix use-after-free in
>  network stack callers"), which introduced vhost_vsock_hash.
>---
> drivers/vhost/vsock.c | 9 ++++++++-
> 1 file changed, 8 insertions(+), 1 deletion(-)
>
>diff --git a/drivers/vhost/vsock.c b/drivers/vhost/vsock.c
>index 88a3103..622b9cc 100644
>--- a/drivers/vhost/vsock.c
>+++ b/drivers/vhost/vsock.c
>@@ -856,8 +856,15 @@ static int vhost_vsock_set_cid(struct vhost_vsock *vsock, u64 guest_cid)
> 		return -EADDRINUSE;
> 	}
>
>-	if (vsock->guest_cid)
>+	if (vsock->guest_cid == guest_cid) {
>+		mutex_unlock(&vhost_vsock_mutex);
>+		return 0;
>+	}
>+
>+	if (vsock->guest_cid) {
> 		hash_del_rcu(&vsock->hash);
>+		synchronize_rcu();

We have vhost_vsock_mutex held here, is this okay?

Stefano

>+	}
>
> 	vsock->guest_cid = guest_cid;
> 	hash_add_rcu(vhost_vsock_hash, &vsock->hash, vsock->guest_cid);
>
