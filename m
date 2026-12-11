Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986725;
	b=VkNu13Wq+iisAL4W/YtAuk9CtOPxN+70iaZsCc3PqaX5Lk8H02jyH3qaf10PyW/1IOQr
	 Eu3TNo2i3cb9CvTvFAN69PMqGTejaRtT7VRpZuA/5GuBGXTOrG9TAD8+3nB1xkF9pG/oI
	 Vl35hMBsGqeVOWKMzllTwjYmNP1V1C+aVmrixzZEdEd+QKgp3IDyNUJhsmvD0k3iBslUQ
	 PSV512JlutORhmV80NHCM85an4aIMrokWNEIVRonk6W0hq5tEw2cjrQ2lM53wm6XUHxV7
	 wfKa17PpOQvFtGiwJiycLBIuDgShqb0Iz1Jn0lpwO4kvp95YqJWiA0ps/2WP5CrtL4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986725;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=aKHWLHnkUnWmJjErna7blF1yxBy05X2qeED6ADcVuF0=;
	b=X3KwzPCXeQNFoMjRCFbD6CEYpaq6z5lD7CPjc9wLsFdS80ugMy0Fh/vGS0uAufmhynYv
	 vpIISjXW1L7oN0rdWDs5/XunM/nEkUctNVpOJczONwdhcdmUYzAgPiL5yEh9TsZRbFhjP
	 5nTP90eSObUpp9113YK0HBzwteHCIv5uaMlVeM23jOee+5UGay6CooiFiTuZcWkg5c4x0
	 kZEP+5ra+WU53DyOdBN0D4hdOvfkCUFRks8qRRqofHlYjp32eKpkNGKe5atXNwlM25XQy
	 9PEJRWiR9nfPXBisJ0yordwkrYSkW4BDqr9Lyg3LsANCuezZfuQ6HXC3XWXBbaXrZgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LOeNIoTQ;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40E08606A325
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 10:58:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40E08606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LOeNIoTQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796986724;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=aKHWLHnkUnWmJjErna7blF1yxBy05X2qeED6ADcVuF0=;
	b=LOeNIoTQYA/mXeNACk1IFRVTd5OLuqDPD3JKGpr8VRhEFYmDLN7ybs5igI5VnHKTRyz04n
	xufWRG6iPyIGXVCALDn+x0EHuGPmw0v4qxNLI+LWplQzLP38kpWPyvk0unnrzERGcgNszh
	Iy5RceAix39NC9KMlWkwiF8nqvyHd3A=
X-MC-Rep: binary re single
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-519-jDf97KsmOSO8wYBzwedhVw-1; Fri, 11 Dec 2026 10:58:42 +0000
X-MC-Unique: jDf97KsmOSO8wYBzwedhVw-1
X-Mimecast-MFC-AGG-ID: jDf97KsmOSO8wYBzwedhVw_1796986721
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bc07bcb7ebso3794555e9.0
        for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 02:58:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986721; x=1797591521;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aKHWLHnkUnWmJjErna7blF1yxBy05X2qeED6ADcVuF0=;
        b=GqheT/dwgydNhv4WSarJidqB512OoyskpBz0hi+WN6lN4U5h8oobU0CmSgCuDA/BdB
         HHFUkie6VpF4ANN1mBfobfJrSI6SbwuSr427dUamePoKPbea8tM5UdO7I/keBO5E9Pqt
         aoRecgFwGsnwxF2Hdey92R711ddnP0ZX25Ctj0rqbgUEh6bvI3jV7UcmO4Mf9wMxyVEP
         O+4DWHuyezKKOQP84DaxmD27O7we85nDALRVs6IOS9CmRKcWxdah3HZnNTwmyXVqqKGR
         suRQ4+EBwbeCo/eL1QsMZCkoYbdy4HiUHlEOv974Zp/rQ2Z0xaKJrIHtEUiBb/dYvg36
         Q8pw==
X-Forwarded-Encrypted: i=1; AL+hErHv/62EIPE3Iuqs3cwXeqct9HlD0kXOXvWOZvVT2pAb2jQTjS6XXSbFa2FeOAkQjxM/dk5Y1B5+jSDYPc61dg==@lists.linux.dev
X-Gm-Message-State: APuU4Z8U44UKC+rzCjiMrsQvx0DJVqYmt5sNb6Ub03vYuQmBi5aoaCek
	SMWyAlF+z9UaE7v7q/jES8wFTz4L9H8RlQ061hp02AclE1wTzP00vrTh9cJfP+U1TdYjDnEOYlf
	ano6gLcYy9YqOKGAthD1eOuPLDPl1btIM6nIvpe3Oan0v1i3tX1mT2c+wrv6L6pQMCLin
X-Gm-Gg: AZFdTZfMD1WYcHYt9CdJ2OaHUkfSHUnW3xKMVC478bkDmNLpOd5Wh3IRqat2cO454A9
	gwhn6BVnQap/JjHZOFRBnXGVbStNljNza/ds3j1agdz3dFkfPHcCLKWEvf/8IABMi9Gx5WmmCNl
	MK9tYm0nnNX5cq5CNAJGvTTobtZ/n7FJs7uKbDbAbQbf3QyKFcpv+K/fo4pO/fOIVNQLuZvkecD
	ES3sj2JKCwfvOeoqkiZBVc4qVktbEPubDM1eS/iAEqkm7i7GOFvEtSKrFZiHMiNIyofllQ6hCxJ
	U/RlG/t/t/R2jyT1jpsqtFLkxYStX/G4kIbwvsLFMzPF8V/40No8nQjCNePn+/sZZw7AzolxMJk
	PBMhK6AjF7947iMu82W/yc1b91JfCB39OW+yLxWkq7wNsaxtfw/Xkmg==
X-Received: by 2002:a05:600c:4ec9:b0:4bc:2b5d:d371 with SMTP id 5b1f17b1804b1-4bc2c948419mr22428165e9.15.1796986721490;
        Fri, 11 Dec 2026 02:58:41 -0800 (PST)
X-Received: by 2002:a05:600c:4ec9:b0:4bc:2b5d:d371 with SMTP id 5b1f17b1804b1-4bc2c948419mr22427715e9.15.1796986720985;
        Fri, 11 Dec 2026 02:58:40 -0800 (PST)
Received: from sgarzare-redhat ([80.116.143.202])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a3ca90sm38437615e9.0.2026.12.11.02.58.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:58:40 -0800 (PST)
Date: Fri, 11 Dec 2026 11:58:33 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Michal Luczaj <mhal@rbox.co>
Cc: Bobby Eshleman <bobbyeshleman@meta.com>, 
	Stefan Hajnoczi <stefanha@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
	Simon Horman <horms@kernel.org>, Bryan Tan <bryan-bt.tan@broadcom.com>, 
	Vishnu Dasa <vishnu.dasa@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Haiyang Zhang <haiyangz@microsoft.com>, 
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>, virtualization@lists.linux.dev, 
	kvm@vger.kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-hyperv@vger.kernel.org
Subject: Re: [PATCH net-next RFC 0/5] vsock: constify transports
Message-ID: <axvXL9RvixeF1Y3Q@sgarzare-redhat>
References: <20261203-vsock-constify-transports-v1-0-ed0c08ca9e0c@rbox.co>
 <axLn6cRuGGSMBisR@devvm29614.prn0.facebook.com>
 <a9af3137-008b-4f84-ac77-776b03bc38ba@rbox.co>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <a9af3137-008b-4f84-ac77-776b03bc38ba@rbox.co>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: bBkRQmDqt4Asb6lRXjVMzFOhTigl_NsvdCZiv5YNpSw_1796986721
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline

On Fri, Dec 04, 2026 at 08:06:19PM +0100, Michal Luczaj wrote:
>On 12/4/26 17:18, Bobby Eshleman wrote:
>> On Thu, Dec 03, 2026 at 05:32:16PM +0100, Michal Luczaj wrote:
>>> Hardening in the spirit of commit 56130915bbe3 ("VSOCK: constify
>>> vsock_transport structure"), which constified the only vsock transport of
>>> its time, but then effectively got reverted in commit c0cfa2d8a788 ("vsock:
>>> add multi-transports support").
>>>
>>> virtio_transport structs are immutable, move them to RO memory. No
>>> functional change. Value added: less .data, fewer options to take over
>>> function pointers [1].
>>>
>>> File sizes are essentially unchanged (deltas -8 to +64 bytes, <= +0.01%).
>>> Sizes of .text and .bss are unchanged, only movement being few hundred
>>> bytes of the transport structs relocating from .data to .rodata:
>>>
>>>                                       .rodata  .data
>>> vsock.ko                              0        0
>>> vsock_loopback.ko                     +384     -384
>>> vmw_vsock_virtio_transport.ko         +384     -384
>>> vmw_vsock_virtio_transport_common.ko  0        0
>>> vmw_vsock_vmci_transport.ko           +352     -352
>>> hv_sock.ko                            +352     -352
>>> vhost_vsock.ko                        +384     -384
>>>
>>> [1] https://www.kernel.org/doc/html/v7.4-rc5/security/self-protection.html#function-pointers-and-sensitive-variables-must-not-be-writable
>>
>> Thanks for following up on this. All LGTM. Sorry for letting it slip
>> through the cracks in my series.
>
>Great, I'll wait for your series to land and adapt this accordingly.

+1 in thanking you on this ;-)

Stefano
