Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294623;
	b=o0OgQ0sQmVVLj7J9/1zg/eZ45Lj47oiMrHdZRS4y4QZRW7Q5W8xMoFxZMGn8UxOGMlkk
	 Zdx4iyLsO6RJj3or5NQ3mgMD1JECN44UKhx9ypCWUkUElmAinC2qkyXN62m6Qh4uOgJmN
	 4EdLb3uQWhbgvHbgoN+ySyz+pjkmsmQCLYR8oX/+av6/PtQxShc/cJZScftTpx8TZ+Ywz
	 zlhxcWka0JqzW6q5vHT6gB0kLgqpSJRqsA8Ok7xTJNo6br6V4PtVnv2upco5XYXI8hbJ9
	 KXhL5GEd/0V2gCPNPMwz4xAUicRdDBjJMSaLrJFw/iHKdPGoUVzRn4ZjOHA8aTLd/Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294623;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=OATzN3YacwXVdOVH1s0PyJX5yWgwc03ranF2XCyglEs=;
	b=jNb1cLjneQ6x2j0cqLIXzSWmDCxpaswgJSjtOz3okoBuU6ApjTRU4cF7o5rWu++RJxG8
	 KnlLdfyeTTxTX8bLfuBKiT+xba94yCiZSJjLhRDpMe86QgmCAhr0SwRQ6z4cHgO1smk/x
	 2AOBkkl0bRXf+NpMli2iaee6z2uBZAdSK8j0wN17paEz6XMByrUj+7fw7XzlmTPgrb9mL
	 biq7tqqqIKV+jFt9i+XmrqNHx42yghXvImqL5Bqo/lmZWCW9Urjai2vS60WEASpPiSOhH
	 5KV4VgPZ7KDmFT3Ms7sSmXAf6nANgeSbZdd2C8CDgWsyvl4I2Lb+JpK4J0lPMps2Ehw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SPqhbny2;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1350606A32D
	for <virtualization@lists.linux.dev>; Thu,  3 Dec 2026 10:43:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1350606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SPqhbny2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796294622;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OATzN3YacwXVdOVH1s0PyJX5yWgwc03ranF2XCyglEs=;
	b=SPqhbny2AuEKailsQ0by0V0HcRS9EZEgFt/J+ulUnZkJnHJuN3WYxmTiMsNaJc6J87D1nf
	2YeWtBtQr5fvN/Pu9+cf9vku67TyvtdsjmIQZ6YLLSrPI9Ct9JYS+29blyIyKIIO/5lni3
	mK1FvVDpEyCwM2jNaUbemaGKPHITXRY=
X-MC-Rep: binary re single
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-39-BBI1700MNH62WPI7yH255Q-1; Thu, 3 Dec 2026 10:43:40 +0000
X-MC-Unique: BBI1700MNH62WPI7yH255Q-1
X-Mimecast-MFC-AGG-ID: BBI1700MNH62WPI7yH255Q_1796294619
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4cdb04d7ecaso1010195f8f.1
        for <virtualization@lists.linux.dev>; Thu, 03 Dec 2026 02:43:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294619; x=1796899419;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OATzN3YacwXVdOVH1s0PyJX5yWgwc03ranF2XCyglEs=;
        b=Zq9Rv0hirhRSNXsJFMQkveC5HoCBtXDifYaP0dQYMxsUdT8+ybuUYWO7hcJLwwkFoM
         cBXuv+8LMbzNjoc4q5wW9/s1e2wbfhwHGUIb1uhsgQNCZjTvoPv3rU3J/fzOpyyc1qle
         pihyFQb0CBM2UEnOEqNzVeTzbx0Irv71tRson8lwMzE8RqKT7zCfgrCPQDAi1Fhy6iL3
         xooV+1R9e1jLfonyai9eGVBSOuEjIYg88Kl2VQlWPNTe4Il3y0PFi86Zdcfyluz7aUiy
         kFqg9lsuvSsTWEmPSATXtOln2AgtYk3CXXicUyQ+e98RZpMtq1iDsqowA1wMfYavX7iQ
         6fuw==
X-Forwarded-Encrypted: i=1; AL+hErHzTTvWoYto4MPulf1a6pSwUir4yJuZTMlAnkmsI8276eeC18qzPCKOZmxk+RTufk8jeSZ8PEaumyV1kgQghw==@lists.linux.dev
X-Gm-Message-State: APuU4Z/xXnJCIwgD4heWsqVig72loZ7Yyc1ZdhNscbsTEmCDan3GdN6y
	s9woBVYpxwQv5p/rLQnyWNLNfL2KgO/8klCnAtKJCFvGP+NlIArfZtJbhUPvtub2C/X6BKTa7rT
	/8gf/tlosQ+0S2Pahlx9tMq4xFoVd9Sagg92Z29k+2UOKEBBlFzS7Xhs+5qCOEbdyY1vN
X-Gm-Gg: AZFdTZcwFyr1lXarXqfeFsMMdHEzEhcEnOnnhNFG6NGe5wcMrFtXkR8rRqJQdPeaxmR
	BQgB3dMaOaKU/lsHC3rQxop4zQ1NW8ffvfHC/GwmhPhp0Y06RAPfRo59lbPTrigqu57t7oRfEg+
	byTeQM4UhIfFxoRQLrIGpJGkIqeuvBiXqNeFAm42H691hA1agiLa/BU+k8Xd51qP4C59JJJMWx/
	4W1wAJ86TpXrzHInxsgmLyvsGTZ12MaXoF9h3IxI6lnmwOLl2AfCN/um5KfeSCrOkw1bt4sW5Yg
	NNNeFaIvfjeSRsTJRzTFeLDeThiVFY4GfkA1sPkaWhi2Z6bghdSQoeB6IoQiuM93nljxIKJu34f
	Zc4UD3MI9pgzIt5gRqeM9wM0O51ixYW8pEJj9aRazCpQWF8CvJFA=
X-Received: by 2002:a05:6000:2f89:b0:485:8cc8:1f5f with SMTP id ffacd0b85a97d-4ae0a0b0809mr75577185f8f.42.1796294618769;
        Thu, 03 Dec 2026 02:43:38 -0800 (PST)
X-Received: by 2002:a05:6000:2f89:b0:485:8cc8:1f5f with SMTP id ffacd0b85a97d-4ae0a0b0809mr75577138f8f.42.1796294618245;
        Thu, 03 Dec 2026 02:43:38 -0800 (PST)
Received: from sgarzare-redhat ([94.32.63.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm79791226f8f.56.2026.12.03.02.43.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:43:36 -0800 (PST)
Date: Thu, 3 Dec 2026 11:43:29 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Krzysztof =?utf-8?Q?Wo=C5=9B?= <krzysztof.wos@gmail.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Bobby Eshleman <bobbyeshleman@meta.com>, 
	Jason Wang <jasowang@redhat.com>, Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, 
	virtualization@lists.linux.dev, netdev@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] vhost/vsock: wait for RCU grace period before rehashing
 guest_cid
Message-ID: <axFG8LeimFx1Zrk9@sgarzare-redhat>
References: <179627895906.335073.17960904565008606745@gmail.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <179627895906.335073.17960904565008606745@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: vpFLyTjgy9Us9pAflC40-Ck88p2J6VLH_Dck30ORDVQ_1796294619
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Thu, Dec 03, 2026 at 06:22:39AM +0000, Krzysztof Woś wrote:
>vhost_vsock_set_cid() (drivers/vhost/vsock.c:832-867) updates a struct
>vhost_vsock's guest_cid and re-inserts its embedded struct hlist_node
>hash into the global 256-bucket RCU hash table vhost_vsock_hash
>(DEFINE_READ_MOSTLY_HASHTABLE(vhost_vsock_hash, 8), line 46) by calling
>hash_del_rcu(&vsock->hash) followed immediately by
>hash_add_rcu(vhost_vsock_hash, &vsock->hash, vsock->guest_cid) with no
>intervening synchronize_rcu() grace period.
>
>In addition:
>
>1. No early return when other == vsock: Re-invoking
>   VHOST_VSOCK_SET_GUEST_CID with the device's existing CID falls
>   through to hash_del_rcu() + hash_add_rcu() on the same bucket without
>   a grace period.
>2. Unsynchronized plain accesses to vsock->guest_cid:
>   vhost_vsock_set_cid() performs a plain store (vsock->guest_cid =
>   guest_cid;, line 862) while vhost_vsock_get() (line 81, under
>   rcu_read_lock()) and vhost_vsock_handle_tx_kick() (line 575, under
>   vq->mutex only) perform plain loads without READ_ONCE()/WRITE_ONCE().
>   (By contrast, vsock->ever_started in the same file already uses
>   READ_ONCE() at line 311 and WRITE_ONCE() at line 640.)
>
>Overwriting vsock->hash.next via hash_add_rcu() before active RCU
>readers have exited their read-side critical sections violates the core
>hlist_del_rcu() contract: readers currently positioned on the rehashed
>node are silently redirected into the destination bucket (or back to the
>head of the same bucket). As a result, concurrent lockless lookups for
>unrelated live VMs sharing the same 8-bit hash bucket can falsely return
>NULL—causing dropped packets (-ENODEV), missed cancel_pkt purges,
>erroneous ECONNRESET teardown of healthy VMs' sockets in
>vhost_vsock_reset_orphans(), or repeated/looping traversal within an
>rcu_read_lock() critical section.
>
>Fix summary:
>
>- Return 0 immediately when other == vsock (eliminates redundant
>  same-CID rehash).
>- Serialize per-device CID updates with vsock->dev.mutex.
>- When reassigning an already-hashed vsock (vsock->guest_cid != 0):
>  unlink via hash_del_rcu(), clear vsock->guest_cid to 0 (WRITE_ONCE),
>  release vhost_vsock_mutex, call synchronize_rcu(), re-check
>  vsock_find_cid(guest_cid) and (under vhost_vsock_mutex)
>  vhost_vsock_get(guest_cid, vsock->net) before re-inserting. Clearing
>  vsock->guest_cid to 0 while unlinked ensures that if the re-check
>  loses a race (-EADDRINUSE), vhost_vsock_dev_release() will not
>  double-delete &vsock->hash.
>- Use READ_ONCE()/WRITE_ONCE() for vsock->guest_cid on lockless
>  read/write paths.

1 commit for all of those fixes?

BTW it seems your LLMs are founding the same issue in the last weeks, 
so, please, before posting a patch, can you check if there are patches 
fixing the same issue?

https://lore.kernel.org/netdev/20261129050514.1278990-1-phind.uet@gmail.com/
https://lore.kernel.org/netdev/179602872770.13688.17108715679213800277@126.com/

Please test those patches already posted, and comment on them if you 
think they are not complete.

Stefano
