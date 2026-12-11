Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796976039;
	b=WrGQ5EF8o8H3aOt69aAOrnU3mPYzyiQ5T+TDeQciWBVOA1rLB95ar1sgs3zFYsGNvJKk
	 3j867Jf1W0eK0i3Fald5/C+I5efwINMcE3yI42q5s2WQCZwwtaHPvSy+lEgrWHYHYN6DI
	 OTaRVBh5HgVHJ7NRC61aZOQ90/P+hUEaN1zo+DptYUN+qXPD2rqjHxREg0KAr0t+pPjWh
	 ARuAJSfO4L5SoEFDym9VAbB9R3Ouj3VBpurxKhWAGooO+HcdBR+WZa+isbKuwCCZdVj3Q
	 nOSS0U7GdhHR2jYChkLXml4A2cbEDMUpK4C9mlKjQ6z95bPfd+9/H0bDinVgJFFVZMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976039;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=dn0gpnb3cTmH4m+xJ+c4oF+WvTIvk42WlwrplLBLM4Q=;
	b=rV/8omBK26wQF8944feVd98a8HzZghF/t2ZZ7FE/lf1fqyoYKPVpwTj0KTf9AIzHozzp
	 6N3tF4C6FWOyEWroc/K2qQlxea8LMDI4so/1rCKi+jBBbf/OheNmwP3pzTpyO8UHuDHla
	 tA1hTXAxYdZPhU0wcewZYHpYFYAWk+q5vuuTGRqVM+cjNvYO98q/Of24gGtp3YhetM47e
	 4nbvZzDS0zxw6zxY00KU77J1CqGEplwJNnRMB/nyrEEksi0osx/w5rzclEPovCLjJxcsY
	 LAO6LKMWYdNL+E04XUrM0ECFVF19F/8MHAGnTm/f45zG3gwg7xydlmgNrS0coVlSJTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MFFphdnB;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C71606A336
	for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 08:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1C71606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MFFphdnB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796976037;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dn0gpnb3cTmH4m+xJ+c4oF+WvTIvk42WlwrplLBLM4Q=;
	b=MFFphdnB9hOkLc+GLfr6zetUHXD66/TZ7vxOWpNmdtNKBMe8dvQzLupFhwjV2BnKQzP3WI
	TQIi6xdnhS53ZT1EXE3h7FdTjWWwHnfBXqxm3NIQeN9tNGnXryE2rmamaE+VpAmxjQ22mH
	94GPpUBl3FxNwQSRqTm5kXz0WPF3MH4=
X-MC-Rep: binary re single
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com
 [209.85.128.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-622-xepEGih9Nxib0LbaO91Qcw-1; Fri, 11 Dec 2026 08:00:33 +0000
X-MC-Unique: xepEGih9Nxib0LbaO91Qcw-1
X-Mimecast-MFC-AGG-ID: xepEGih9Nxib0LbaO91Qcw_1796976032
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b74d3a1521so10835607b3.2
        for <virtualization@lists.linux.dev>; Fri, 11 Dec 2026 00:00:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796976032; x=1797580832;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dn0gpnb3cTmH4m+xJ+c4oF+WvTIvk42WlwrplLBLM4Q=;
        b=NhpZUyLiSvK+yCvk39CLUrTbFWMvjZ9EPNs5M81Vx7Yz71mSGqdDEUpEPabtyJMMZk
         hED5v6Cmzoyz3TRkMTkfT2zDnTqjKhsg4VWCSmmIMuMAwvY6M2DEa7lWwy3sNvCk782h
         9ViR63ChzqTADfKtPMAObeSVcYPZPtxDPYFX/jnvdT1ZKfhxwdY+jaF1lSQ/b5NoyCEm
         g0lOXtSfTKNZBGi1cQDN16+gM6tfmQhQSmG/6UT8MnG0avaFx6TkYyfO5rsUrYH3/wh1
         tOEI+cGBR93ljiCth1RAwcmIl62jQMEKpp7KBH3sG/SpC0jvGS2daU2zF8CfN61vjeMp
         EVGQ==
X-Forwarded-Encrypted: i=1; AL+hErFEteT9MKAOtjxSSOu337/apz0Wbzwg02J+Vev8ipPRJt5fZVsuQfy9AcyG8cnQvVXRnjEFZrj9UKf4Ebvt0Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z/uXnPGmzYHCmlmy7kp3nSowUkNX0hiRshQ1kS8H2EOWJ+xviT5
	/D2uFDDNqCOrqwJlGEYnN73xsrgXyN0qp7c3q6DeQLPS5cM/fVzeQCwru2hXR9zslZ+KJ9MQyH5
	bEfS0ULSkv7oZ0qrhpNCE/aIZE3capLMJife2/f3pv22Z00mLirqHQGL2GcJO5Ipy0xuE3ogkPp
	7SYLPWjMF6k7mb/yyiI380EqFx32acHJ4ENnFvpS5abHg=
X-Gm-Gg: AZFdTZfLoV3s6hUiFQuFt/aKRZWwQ6Zr9pLReQhQXFVzssRIJCK+Hmermz3y5wKtyTJ
	eMN8CxSK7/k1iMCmjU1Xx1WMK6Q2ucVlPmyp03FXb2iTy0r7qzR/TxVQUOBtqVrcu4aIQ9x519O
	7Q7Jt5ichUAQrRPkFSUdTUruuPrTCpNWbUE4c3fXrNt+EuVzC3gV4Ze9i7/HFqdM+wsIWBSoz+1
	iiYEwBdRsdpORO1p1XoiijgpEbsrDIIuJ5yMh+Yja0OIarNh2fody73Qdw=
X-Received: by 2002:a05:690c:16:b0:890:c0ab:2303 with SMTP id 00721157ae682-8b75ea73675mr9831697b3.21.1796976032404;
        Fri, 11 Dec 2026 00:00:32 -0800 (PST)
X-Received: by 2002:a05:690c:16:b0:890:c0ab:2303 with SMTP id
 00721157ae682-8b75ea73675mr9831617b3.21.1796976031858; Fri, 11 Dec 2026
 00:00:31 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261211045934.3948-1-yanhaishuang@cmss.chinamobile.com>
In-Reply-To: <20261211045934.3948-1-yanhaishuang@cmss.chinamobile.com>
From: Eugenio Perez Martin <eperezma@redhat.com>
Date: Fri, 11 Dec 2026 08:59:55 +0100
X-Gm-Features: Aa3M54o093NB3JmelhXFXp6Nf-9_ibEdttJzd_gd2lh5UAkJls5iYATVbgNduf0
Message-ID: <CAJaqyWfr1V21vrDMvur3sLeum=Jp7V87fikLAreGsJN-rveXcw@mail.gmail.com>
Subject: Re: [PATCH net 0/2] virtio_net: restore the receive filters on resume
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: netdev@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: W5hM3l_Zl2-1oJB6f7kMWQHPz6F_pc52Rs8Zems__80_1796976032
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 6:00=E2=80=AFAM Haishuang Yan
<yanhaishuang@cmss.chinamobile.com> wrote:
>
> A virtio_net interface can lose traffic after suspend/resume: the reset
> puts the MAC address back to the default and empties the VLAN filter
> table, and the driver doesn't set them again. Patch 1 restores the MAC
> address, patch 2 the VLAN table.
>
> Tested with s2idle on arm64 (TCG) and with S3 and hibernation on x86
> (KVM), KASAN and lockdep on. Unicast ARP replies after resume, the same
> in all three:
>
>                             before   after
>   new MAC, untagged          0/5      5/5
>   default MAC, VLAN 100      0/5      5/5
>   new MAC, VLAN 100          0/5      5/5
>
> With vhost-net the device state is lost too, but packets bypass QEMU's
> filter, so none are dropped. The virtio_net selftest passes.
>
> The issues were found with the help of an AI coding assistant.
>

Good catch! It seems suspend is not used very often :).

virtio-net needs to restore a lot of other features then: rx mode,
guest offloads, coalescing... Do you want to also send a patch for
them?

> Haishuang Yan (2):
>   virtio_net: restore the MAC address on resume
>   virtio_net: restore the VLAN filter table on resume
>
>  drivers/net/virtio_net.c | 76 ++++++++++++++++++++++++++--------------
>  1 file changed, 50 insertions(+), 26 deletions(-)
>
>
> base-commit: acd9eeed81f734009a5ef96724962f300a8ec525
> --
> 2.43.0
>
>
>
