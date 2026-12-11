Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986779;
	b=ZuLiuSYohggrggfYz8dSzYPLyCd8osaagn1//6qnvA9zfvGgFx9An50ldquo2T0B5sWL
	 RsZCKe13no4XCqpTzresWBWI65vYTYuSSkdO+VoAAgf3uXIa1sC9KQjJmDfRomLXJuQZc
	 D7YGwyrOAI0Sb/cz8zF/4JM2zEM/M9oHK21LM/UIW15tYwMPplXgAZnnZMDgcFkeCCJOe
	 uQsQiEVhQ1uW6OVbXtcml+JiczmSzXLt1tTrVsWT1aQBx8r/DRRWGb2h3SpTDZ+Ng7wqg
	 0Jl33pJbUM4KuMnLbCQ2QrhGfyHXYby93zPErtigKGEc7oDjPoyjtI5jkLnL+vIsPJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986779;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=cp1MULf3fbq3D3GQvjwi8pKXsBfIbBftSK339/C3YRM=;
	b=z6KEfudnxJcIwS09oQsGmmrMtr5wsNGx2Izi9ONoiZvxBRebCPZUj663XgeainPce0dL
	 c/v9qSTxQ9rra5+E188TPr5gwTajDB1Weu/p58FV/qba4LeVbSBcYA1rpurzUQV5x2uiH
	 M/3LzTMA2I+gWp4wnFgIP746jhiLfMOXqSUqbF99uaTZueC4sToacjQuIpiPA+bHXzlcZ
	 RZf6d4mOpFgriAsqDDkeAwLTSmL4nGX+b7N2pwzNKX2SkDgOHPSo3JlWUsRHEcyCPmF1R
	 ni0Gxlnv0RFm8hkKe4bgItYEpo/ZYaT9W4T45cF8onGOjZ4NqKP9/jDN8eVikkqtOZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SWOJJHBN;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E0C606A33B
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 10:59:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8E0C606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SWOJJHBN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796986778;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cp1MULf3fbq3D3GQvjwi8pKXsBfIbBftSK339/C3YRM=;
	b=SWOJJHBNTml2mAYoYZlE1qrIEVWpM6oJ5dbzWoi3wiXVut5PH0UVJnsm+W+qN5hYrZb8oH
	5oxbrjY8GspDuHq3G0a7Aizx5LwRds/zvvPEENvAgYLx9ryLBoIUivTXVLe3ZGWpSzIbgy
	uDQTcubTITfQhc1aqtO6zvlOBgS+7TU=
X-MC-Rep: binary re single
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-194-yZJCDlT0MnuJ3Z_BSiEB9A-1; Fri, 11 Dec 2026 10:59:35 +0000
X-MC-Unique: yZJCDlT0MnuJ3Z_BSiEB9A-1
X-Mimecast-MFC-AGG-ID: yZJCDlT0MnuJ3Z_BSiEB9A_1796986774
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bbdd4beae6so2913115e9.0
        for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 02:59:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986774; x=1797591574;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cp1MULf3fbq3D3GQvjwi8pKXsBfIbBftSK339/C3YRM=;
        b=B0UJ3HwwFANttY+Yc4q5KYMJngc7wwp0LE/4wugss25CmpLWEABAb/frZJYCgaS+5i
         xIMso5wkf7/BszZwVXtnILtTIW6EMBGaz/ZYCJQoBmoGYrXzTzJkqeFsirzbgOaQNP14
         H8lay9IBJHBpyzS/2Flo8gNJCcK1u9IwH3txiwxXof0W2DNydhT8nHUKgD90lStypb5O
         wx/J+z+M2QSUOR5F1iOYEJTt6eYDiBFH5B48WLxvjOrkWNBUlRNB6kVjv/TL1T7nfeM3
         GGA7tdQJoRlJuUNvPTncwXxcnDl4pmuBmwJ+XZet6gnAvwxFabz9+uTmfx92Z+b4OFt7
         xPBg==
X-Forwarded-Encrypted: i=1; AL+hErFoBl17Sz/3IM3nA7SMbO6DFicXwv5WvCbzwDGkLyUSztO2x/3fAj3BkulJa96orIXPeH3z9NkvwDxGhlW6dQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+fqwHIEbiNwGwjQEwZVvN+ymq0jRlUDViDrXznNUIzwx/jJUDl
	EPLYPWwpgwwzQ0F7/UAop7ExYHv+5R4DDOcEQXbg/Y1D5jjM7Epi2gyp6mEddDVEtUdiF3mOcvX
	UAFyS4XB42BuGsIs2aivYkAQA16ZYPC3/5H3Z+DBiDAMKk2F7nmocdoVx6uqutaZFD8sc
X-Gm-Gg: AZFdTZfG2YLH4m8b2tFa39jd5NryJQz+4Aa8KdKp0H38jVb7AdTq89c9e3zOPg5SMXa
	WIaGm4/FGAgZ0lZdrYAkzasCAS+lTvas5d082uPtH6VcqQE1XTlvzN6X+9fcXNxoLEREPWe1MV2
	PoWh+Ssg4KXNLs0rPFPrfwn6AlBDiV8myAy9KgW6DcMQqHnWVeSDl7H8w19lWRlv0UwDFJyetth
	GXl7Dgl7OC6HsQu/9srObxKsRcASbgwkkZInbnSQZjom+mpBe5Yh3nzCn/2GiBAJJvoY8MWtDQr
	J9l34E7vXAyD+fZpjEHLQ/J3yvy+0x90uo2K5sgzz1Xm5qMTfxAS/B5P7xS4N5M2CpFZMQ6bnX4
	LxF5ao+3jMceRZVV5/DGwv0UEHZF9gditeC/1UCDc5YVA+flIXdyoEQ==
X-Received: by 2002:a05:600c:4ba3:b0:4bc:eb1:5575 with SMTP id 5b1f17b1804b1-4bc2c0786admr16910245e9.16.1796986774368;
        Fri, 11 Dec 2026 02:59:34 -0800 (PST)
X-Received: by 2002:a05:600c:4ba3:b0:4bc:eb1:5575 with SMTP id 5b1f17b1804b1-4bc2c0786admr16909945e9.16.1796986773872;
        Fri, 11 Dec 2026 02:59:33 -0800 (PST)
Received: from sgarzare-redhat ([80.116.143.202])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b336bsm4863386f8f.13.2026.12.11.02.59.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:59:32 -0800 (PST)
Date: Fri, 11 Dec 2026 11:59:29 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Krzysztof =?utf-8?Q?Wo=C5=9B?= <krzysztof.wos@gmail.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Bobby Eshleman <bobbyeshleman@meta.com>, 
	Jason Wang <jasowangio@gmail.com>, Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, 
	virtualization@lists.linux.dev, netdev@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] vhost/vsock: wait for RCU grace period before rehashing
 guest_cid
Message-ID: <axvXbpa4TFiraWd4@sgarzare-redhat>
References: <179627895906.335073.17960904565008606745@gmail.com>
 <axFG8LeimFx1Zrk9@sgarzare-redhat>
 <179630003262.439139.12879743486189024236@gmail.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <179630003262.439139.12879743486189024236@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 2278RH0ZMiJUli9Gxdz57Dim8Nz7_UH5Tam8QnYQh60_1796986774
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Thu, Dec 03, 2026 at 12:13:52PM +0000, Krzysztof Woś wrote:
>On Thu, Dec 03, 2026 at 11:43:29AM +0100, Stefano Garzarella wrote:
>> 1 commit for all of those fixes?
>>
>> BTW it seems your LLMs are founding the same issue in the last weeks,
>> so, please, before posting a patch, can you check if there are patches
>> fixing the same issue?
>>
>> Please test those patches already posted, and comment on them if you
>> think they are not complete.
>
>Hi Stefano,
>
>My sincere apologies for the duplicate submission and for bundling
>multiple changes into a single commit. This is one of my first kernel
>submissions: I checked torvalds/linux HEAD (d06ce6f1eb5e) without
>checking net-next and lore.kernel.org/netdev first, and I should also
>have split distinct changes into separate commits. Going forward I will
>always check net-next and lore/Patchwork before posting.
>
>Please drop/ignore this patch in Patchwork in favor of Nguyen Dinh Phi's
>merged net-next commit c68d8b4cb2e7 ("vhost/vsock: annotate lockless
>accesses to guest_cid") and Bilal Hashim's v2 thread
>(179614298864.2872.3567081270371906851@126.com).
>
>Looking through Bilal's v2 and Michael's hlist_nulls follow-up there,
>two small notes in case they help that discussion:
>
>1. On Michael's question whether synchronize_rcu() runs on every VM
>   boot: on initial VM boot vsock->guest_cid is 0 (kzalloc'd in
>   vhost_vsock_dev_open()), so synchronize_rcu() is skipped and only
>   triggers if user space calls VHOST_VSOCK_SET_GUEST_CID again to
>   reassign an already-configured fd. Still, holding global
>   vhost_vsock_mutex across synchronize_rcu() blocks unrelated VMs'
>   vhost_vsock_dev_release() and SET_GUEST_CID calls during that grace
>   period, and leaving vsock->guest_cid non-zero across synchronize_rcu()
>   lets vhost_vsock_handle_tx_kick() keep accepting TX packets with the
>   unlinked CID until guest_cid is updated.
>
>2. On Michael's hlist_nulls sketch: get_nulls_value(node) != bucket
>   catches cross-bucket moves at end-of-chain, without needing
>   synchronize_rcu(), if other == vsock returns early. One subtlety is
>   same-bucket CID reassignment (e.g. CID 3 -> 259, both hashing to the
>   same 8-bit bucket): if two instances in the same bucket are
>   repeatedly re-added at head via hlist_nulls_add_head_rcu() without a
>   grace period, a concurrent RCU reader positioned on them can bounce
>   between the two nodes without reaching the nulls marker. Also,
>   hlist_nulls_add_head_rcu() updates n->next via WRITE_ONCE() before
>   publishing head->first, so rehashing an existing live node (unlike a
>   freshly allocated SLAB_TYPESAFE_BY_RCU node) needs smp_wmb() between
>   updating guest_cid and overwriting n->next.
>
>Thanks, and sorry again for the noise,

No problem, but please post those notes in the related threads.

Thanks,
Stefano
