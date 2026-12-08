Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719067;
	b=V+tPM/NRt89oUX3rsAsmV2DOsUKotbTaMEKOed27WWOYo6wh71CuujPdr1qh7oZpOu3E
	 ZDUcWjE32iU1oGL/jTWHSZ/B20xBSyujBZk/ijNKhA1vPvFlrijC6E9MrMTgLJbwMKI3C
	 fYwuuFGJdu3mMR3TpQhBjSg6jNA7UBDQdmF2oDcfEFyzE4LSM7rGNSB0bCEntuAzElqeg
	 CMkV8Sd3IM0cJB8pvCASyvyaCNW+O6UKoN6UXdidfRVLDYvvDzcdEKmTC2rnOCusCrjXw
	 EUkYay+al2u3y8mGMOZEOb4T/2MVxo6DCQoMI5x5KLKRN6kv5pRqVkmVRRjvDS+VspQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719067;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=uQtMKiLF1bn9jnXrVvFHmN1cpCgirZA8Wet9bo4yeBI=;
	b=SvrUuiXxWIhh1yNeI5vq9F9LBe3u3BRTA6dm40l+xstr5MH56ccB/36VT80fWuhDNup2
	 U0f9Sw8O6Ot3WAUaaqRjJ0R2LbYwqMCrS5crZYrYBWKzfYPoIPtR2donMDfd+PcfsUa8H
	 OEJPm9k4Rgxj6wIKioK9TmnKrrsLR8Ge5d3G2Gv9muMZ+ZF+WsDc0ytBtc3jpzc/kQGYa
	 4nUxoGTElm3VcBkqwyOlEJ/nU0N86LlW+Zd0NB+VZApn6jekLi3EiV+zbGA/SOwy5Gc5J
	 a6mLq6QA1vD6S9KZDKW/LDyC7wcTsc84MIyNUy9n0jZByt7mbOJaG5RR8qTD1nYqBbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="B/bsmwGY";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55DA7606A697
	for <virtualization@lists.linux.dev>; Tue,  8 Dec 2026 08:37:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55DA7606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=B/bsmwGY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796719066;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=uQtMKiLF1bn9jnXrVvFHmN1cpCgirZA8Wet9bo4yeBI=;
	b=B/bsmwGYoQxaGI2UaKkS4nasd8DZa602gUJQx+Wdl6/3XGWLC/sxhhVLfcdTHkpZlppuWI
	n7W0kw7Ivi2t6STvflu+3/9mTZZEAZrMS/9xvoxKQS28dbG0nB1vnIk+JRB0m99n4ScGiR
	MZjTCOtLc09/I0qCWkDZNnYeSAQfZ0o=
X-MC-Rep: binary re single
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-311-w8h3ffnJPeq6KwW4tKRY3Q-1; Tue, 8 Dec 2026 08:37:44 +0000
X-MC-Unique: w8h3ffnJPeq6KwW4tKRY3Q-1
X-Mimecast-MFC-AGG-ID: w8h3ffnJPeq6KwW4tKRY3Q_1796719063
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bbe8f1fe67so28774935e9.0
        for <virtualization@lists.linux.dev>; Tue, 08 Dec 2026 00:37:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796719063; x=1797323863;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uQtMKiLF1bn9jnXrVvFHmN1cpCgirZA8Wet9bo4yeBI=;
        b=RVBVrqeIpKG9k8YlK4e8P78GrL5QjCTWsFn0Aa8ZnKLhder7hvQ+mJ84uPWgP9FiVa
         m8Xb0Q5szxWFFByOjxfJSUzP45+/wucmSntax03hehnfvlgzxdFl25GX8mSKb747eaHM
         GZdoue3rqLpFX7EEu59iqkxmGNtlyXjfCgxE6YgzJjiquLY+KgrMi6q4GhO+mx/m8klj
         Ay2G3IkL6J86a/PqnZeXwcuCExtEZQmr7i0k3FEx7Hpm6iuuwZGCyQU/37YI0QkW/+rp
         NdR05SFFduSS+v8dzZqEwvL4++peiJhtcRolZHTRyV7zKiaxY8lCYlkLsjITBA5I/UjI
         Z87A==
X-Forwarded-Encrypted: i=1; AL+hErEe+ZPQeV7S3A4lKqqYLf2uRMeQEmzeD1FuTKbbzzvmXknh/w81Fo/8hF6ZghooWYkswWNQ3PSIONke6r8tRA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+PDKES3AKOKmRByhUm9gW9rgJ8OUFPuMbD3t366woOcPV9/h5f
	WafCHsuFz3DdTjRvxAJvBfqNM/ZWJtnS1pe07KXUTzPuSiWB2jPDRZayn6dfwEvxXiLE9QgxdRO
	imWcsDaiSE8orrJ6odLp3pkik5XB9I6WZRCO74OQ0Qg/mV2bpUFqNS7fvG9Dz0AteQVIN
X-Gm-Gg: AZFdTZe9D/68ykBxiFfOAnX17PgLrdMN4oF3Z9ARFzfU165IKnMRDbxjns9R8OWeDa1
	CFjhbeywoqgr5osG58eXNjGqu9B9+0BzU0hp9VSUhT3UcWkgvzJZstr11fHKHThikCaQ4NqZX5n
	W1hkewLNz0lrACbNp5LXW/BjoXOqOpBi8h0STj4guNzYf1eM5yvKInbeTWR2mihhBDeIZUrvylB
	7Bb7baWigFhcGU8vRoN7lmAgPL2nRUyawRMvsbfori/znGOe4QVCoKvN3WPqHhhbMILXaX5yA98
	E0kHe2mxgtEeYdT/pPw8osAal+IgV9Q9tE+t9O3+AkLnbhifo4lLuewfEzMfLz81Q60eQjhRnyD
	BClpwlcMbf29M9ObEWO4xabH4P9whFEnlxFwlsjp+
X-Received: by 2002:a05:600c:3b04:b0:4bb:db77:2a5f with SMTP id 5b1f17b1804b1-4bbeb8bcf84mr248607735e9.28.1796719062903;
        Tue, 08 Dec 2026 00:37:42 -0800 (PST)
X-Received: by 2002:a05:600c:3b04:b0:4bb:db77:2a5f with SMTP id 5b1f17b1804b1-4bbeb8bcf84mr248607385e9.28.1796719062489;
        Tue, 08 Dec 2026 00:37:42 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dbf82ff3adsm9147676f8f.19.2026.12.08.00.37.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:37:41 -0800 (PST)
Date: Tue, 8 Dec 2026 03:37:38 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: Jiaming Fan <fan.jiaming@hotmail.com>,
	Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Yunjian Wang <wangyunjian@huawei.com>,
	Zhao Gongyi <zhaogongyi@bytedance.com>, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 0/2] vhost_net: do not spin on TX errors that a retry
 cannot fix
Message-ID: <20261208033649-mutt-send-email-mst@kernel.org>
References: <20261206132636.17250-1-yanhaishuang@cmss.chinamobile.com>
 <20261207085801-mutt-send-email-mst@kernel.org>
 <20261208024322.10786-1-yanhaishuang@cmss.chinamobile.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261208024322.10786-1-yanhaishuang@cmss.chinamobile.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: -hFF_ChI0yOOsfEKhED8DNyew-x_2lcPS5PMRNAiSgU_1796719063
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Mon, Dec 07, 2026 at 06:43:20PM -0800, Haishuang Yan wrote:
> [Resending with the lists on Cc, the first copy reached Michael only.]
> 
> On Mon, Dec 07, 2026 at 08:58:01AM -0500, Michael S. Tsirkin wrote:
> > So we are trading a ton of performance for ... what exactly?
> >
> > You send a ton of bad packets, break your networking. Why is this an issue?
> 
> Fair point for patch 1. It costs throughput in exactly the case the
> retry was added for, and the case it fixes only hurts the guest that
> sends the oversized frame. As Jiaming pointed out, Zhao Gongyi's tun
> patch [1] makes tun reject such a frame with -EMSGSIZE, which both
> handle_tx_copy() and handle_tx_zerocopy() already drop. So I will drop
> patch 1.
> 
> Patch 2 has no such cost: -ENOMEM still falls back to the single packet
> path, and only -EINVAL/-EFAULT from vhost_net_build_xdp() are dropped.
> The reason I still think it is worth having is that the same malformed
> header is handled differently depending on sndbuf. With a limited
> sndbuf, tun returns -EINVAL and vhost drops the packet. With the
> default unlimited sndbuf (XDP batching), the descriptor is put back and
> retried forever, so a single bad packet, e.g. from a guest driver bug,
> stops that TX queue until the device is reset, and the worker spins
> meanwhile. The guest only hurts itself, agreed, but the batching mode
> should not turn a dropped packet into a dead queue.

Why not? It might make debugging easier.

> If that is acceptable, I will send v2 with patch 2 alone (also fixing
> the missing \n Jiaming noticed and the now unneeded vhost_tx_batch()
> call before the drop).
> 
> [1] https://lore.kernel.org/netdev/20261129020508.70428-1-zhaogongyi@bytedance.com/
> 
> --
> Haishuang
> 
