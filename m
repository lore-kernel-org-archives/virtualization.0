Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113263;
	b=ZQrJDZxmbELznuCNBEYahJM+2+VzIbqRii6X2I7Gt29PMBx8h2UkWEISsHhm+UWhRyiZ
	 X0twErlPwz6XM7xwF1jhvSh1SEwuqfOU5mCnizyQQVxxRpvL4R7wwJcVNTmpOOuT+8VfP
	 FF/sR+lbVoDBtDGHsVKQgPQtbl0Wl+8mmvkHwzgTXPRjbSuzH4IxgoNrHm/kxaQiizQib
	 wIHO46q9dAXgXPerzjixXz3GgVRczXqcg2uqShewyNdpjvBmJ6BzbOH1vskH4sypK2kK8
	 L5s+82LAYf8SCWCd4uQY6kfGd1zWweiggPNtDrh9/oV8r8qTiaUwBK+t+eJZ9Al9YSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113263;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=1rF5i7MX2zJZsVlGsFKQRq/BdvhdYJAcuhGic1kbOWQ=;
	b=V3yKPMmiKb8o3mziUdlEta+ui+T58ONKUM1Z58gj130/ZT6uGCREHidBTP0rRi0ymjb7
	 RjilA419PU8Y0pJ2FDfQQ/rpbYptE+z/+CzoST0Ko4/LULPgLlqJZ6gNmvGcDdzGASmV+
	 e29fD8TyoT9VZP2ILo4JunA0BB7LZdIkStYpVEkdSCzJPBk9WLY80Ip/hh3U/ONEbPjZ0
	 VVd+A/5wwFfDSIwNO7G9rDjmEaFeiGKKNOBJ5TCl23XldZ1k5I+VPvW6LYjXxXo1D6tQx
	 UumQCbE13VPeRCnhJHkNhPGDVUjkHO1T6ISMhNFXL9rtfNSFtWlMhKE+60DlPX+z4TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FvOXBZvF;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D6FA606A325
	for <virtualization@lists.linux.dev>; Tue,  1 Dec 2026 08:21:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D6FA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FvOXBZvF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796113262;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=1rF5i7MX2zJZsVlGsFKQRq/BdvhdYJAcuhGic1kbOWQ=;
	b=FvOXBZvFh5e3wioBZB+UoeAaQMqr9D2Eay2PiGYFAnPLtv9RZW9IfCbW6lKU2Hy2CwuOQ2
	9bxJ5aKv9eSxhYTST4JykSZ13iOfmtSQJETqR19iikM8G1f16THiPxuempDlJZyeNdHPab
	qilUb9QQPwxPls9XQV8BKw4nGJnN6ew=
X-MC-Rep: binary re single
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-673-WXnvItKFPJC2kXjTbvWUcQ-1; Tue, 1 Dec 2026 08:21:00 +0000
X-MC-Unique: WXnvItKFPJC2kXjTbvWUcQ-1
X-Mimecast-MFC-AGG-ID: WXnvItKFPJC2kXjTbvWUcQ_1796113259
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4a17741243eso26923435e9.0
        for <virtualization@lists.linux.dev>; Tue, 01 Dec 2026 00:21:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113259; x=1796718059;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1rF5i7MX2zJZsVlGsFKQRq/BdvhdYJAcuhGic1kbOWQ=;
        b=ixXDBkHF7W0v8gMeYHR4JU7z29LAoarz+KQyF+KMDbym74FedLI8TL34Sd83uil8VL
         GEz9Geh5s4Pkw7PVgFxbCywCg0hHUINN82rrEL/0lmoGi0NdbMr2aMWWbIxfsqmGX8EF
         67sBVQHl7c1sLaqj178LipUN1B8a3lYB4no9OvERnmDI57xMc4yTTrHsYC/oglhPQ4cP
         MgtrPJFCWq/wmtbPXNBjtYKDaRUH1QZiu0dx5BJlu8Y2x5j8DbumE158ordvVuTztlHv
         tkIZt8gX0MytVgefvThZxglOC3tzB39c1+KYMBNeJRypm49SHp319JBv4EswqaefS5wm
         KFgg==
X-Forwarded-Encrypted: i=1; AL+hErG1hrABlEFvHmnG5XlhYluw6bIoQlzAvyxHj1SJUUT8inwdZuDO0sy5+bGNTdYlQ9FclosiWb5Db7e/oNH4vg==@lists.linux.dev
X-Gm-Message-State: APuU4Z8XuMJOr9WOTE2xzniVjSAzPQtNgM/pnX98f8o1m54mTf20p26p
	sIIlMTIpqpPH3hdQtIPpH7i7FovXX6cK269LbTC8WPiDw/vrH598H//rWtiNkIyBQxJq65xOxC5
	DWr/GRmYedpLN2q1uwOri2Y2L7SUU1sX9mqcfxEhXUntgA/KDUHDauqT810QvtsLzAZlEj2BKgQ
	mk
X-Gm-Gg: AZFdTZd8FfKRC4iNC06ZJFsxSLFa94j59iVQTBUDVr/mkLcM0axrVDOJDhqM+a/Fz2X
	9dzJvBu8pOVNATlKXUIMaZX6aLDaPRMEsfrBxYiT5DmWVIgjpqVGimZ5VRQHudsam7MmS/JeiEi
	TuUg772Mit6x/diINt7VTEWqMwFSUfxpX0cy7qv7fTcdLku7A5xzd2esRD/Yu0YfaccOqSl0clx
	Zy/EmSRWSwdfcXiZfsL2EinzaMc9CWhRqLRNegcqmC0eP1tMW/Xasr/kiTQmhduH4i+Ab6CsGgj
	AXcgGY/H/JXE2D7RfKNK9lqmAc2161yIgbzUMeOou+DOME2eFFZmH7l+YGobLblJ5TOwCX/yecH
	DsvHG8xVig2YdgKApwUWrDbb1V3P6FS6WunWUBC/CUkXoOUy/6qoYFiy4oMIdgP4Jp0oZ9SfYg5
	pLTTuE/FsOxvYQTQ==
X-Received: by 2002:a05:600c:4f0d:b0:4bb:5c97:f4b1 with SMTP id 5b1f17b1804b1-4bb8881941bmr778950085e9.24.1796113259161;
        Tue, 01 Dec 2026 00:20:59 -0800 (PST)
X-Received: by 2002:a05:600c:4f0d:b0:4bb:5c97:f4b1 with SMTP id 5b1f17b1804b1-4bb8881941bmr778949575e9.24.1796113258707;
        Tue, 01 Dec 2026 00:20:58 -0800 (PST)
Received: from sgarzare-redhat (ip190-139-192-82.pool-bba.aruba.it. [82.192.139.190])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a1e8bsm810153615e9.9.2026.12.01.00.20.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:20:57 -0800 (PST)
Date: Tue, 1 Dec 2026 09:20:54 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Bobby Eshleman <bobbyeshleman@meta.com>
Cc: "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	George Zhang <georgezhang@vmware.com>, Andy King <acking@vmware.com>, Dmitry Torokhov <dtor@vmware.com>, 
	Willem de Bruijn <willemb@google.com>, virtualization@lists.linux.dev, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Kyle Zeng <kylebot@openai.com>, Michal Luczaj <mhal@rbox.co>
Subject: Re: [PATCH net v3] vsock: only undo SS_CONNECTING when connect()
 fails
Message-ID: <aw6DWvasV41sBXC_@sgarzare-redhat>
References: <20261130-vsock-connect-close-v3-1-7a9abc4e3474@meta.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261130-vsock-connect-close-v3-1-7a9abc4e3474@meta.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: KSXKx35NWpHauRAWNSYhviz5FNCDKYtrgRAQT52jI7A_1796113259
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Nov 30, 2026 at 04:52:53PM -0800, Bobby Eshleman wrote:
> vsock_connect() sleeps with the socket unlocked. Meanwhile the transport
> can complete the handshake, setting sock->state to SS_CONNECTED, and then
> reset the connection, e.g. in vhost_vsock_reset_orphans(),
> virtio_vsock_reset_sock() or vmci_transport_handle_detach(). When
> connect() gets the lock back, it finds sk_err set and moves the socket
> back to SS_UNCONNECTED. Userspace can then connect() the socket again,
> and a connect() to a CID on another transport makes
> vsock_assign_transport() release the transport the socket was connected
> on.
> 
> Only move the socket back to SS_UNCONNECTED if it is still
> SS_CONNECTING. A socket that got connected stays SS_CONNECTED, and
> another connect() fails with -EISCONN.
> 
> Likewise, only move sk_state to TCP_CLOSE if it is still TCP_SYN_SENT.
> Otherwise a second thread blocked in connect() on the same socket can
> time out after the first one failed and called listen(), and overwrite
> TCP_LISTEN.
> 
> Fixes: d021c344051a ("VSOCK: Introduce VM Sockets")
> Reported-by: Kyle Zeng <kylebot@openai.com>
> Link: https://lore.kernel.org/netdev/20260909-vsock-connect-reset-closing-v1-1-50298b9ccfbf@rbox.co/
> Suggested-by: Michal Luczaj <mhal@rbox.co>
> Reviewed-by: Michal Luczaj <mhal@rbox.co>
> Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
> ---
> Changes in v3:
> - Explain why vsock_connect_close() undoes only the state that connect()
>   set (Stefano)
> - Pick up Michal's RoB
> - Link to v2: https://lore.kernel.org/r/20261117-vsock-connect-close-v2-1-db5388323770@meta.com
> 
> Changes in v2:
> - Only reset sk_state if it is still TCP_SYN_SENT, so a concurrent
>   connect() caller that times out late doesn't overwrite TCP_LISTEN
>   (Sashiko).
> - Drop Michal's Reviewed-by since the code changed.
> - Link to v1: https://lore.kernel.org/r/20261116-vsock-connect-close-v1-1-43fb125973dd@meta.com
> ---
>  net/vmw_vsock/af_vsock.c | 24 ++++++++++++++++++------
>  1 file changed, 18 insertions(+), 6 deletions(-)

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>

