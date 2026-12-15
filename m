Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349717;
	b=0gvUL6lz7eQM2c2x7zzf747bK2zBMnEaCfQI3lM2N2Xwbd+tfQeB+47yQD24ifa9KYjc
	 +6tQhLB1xTq9QVPaaZ/XWoSh4zJpA915O7f6ZIfumVVOpvybsGD7wZEXJI6vk/PnteTZ7
	 IKwPWwihba5wrPn+hEPtYI2p7VPGH8IvwpwSmp7VAUMjzNMKGBL8ig0/34Jbgzhl+zZ1t
	 5n4hCPXxPu9Th3r59eTIn0RMfV/Q2LILhdXUhv5lc71Lt+0AseiMmlXHJ6JbQLROHnqM/
	 JpbA4BADizXwqWFhL6Od6/K/HJ1TXwdc4QE/iam4ZQQkWYFx1MY+/lWdwayZp+v6P3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349717;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zyaKW+XPFU0d6MIyrN7VOYLebB/Gg+hlTW0wON1P1ss=;
	b=eQuLOxp2Z/JfEnkOvDQK0ThikZlnFHwMcZtlohNARe01ckQRR0Faz0e92wc5AFsGjzM/
	 dSwdj1i7mdyTHssyoHLAL6/sfqDMCSP1YU/OHfN640tjWsrW2/kHvpXxJSVZ817C2kMMe
	 3qBeY816dG6B7//PMVlC/IG4pb/FHChBLdOKbIESOFVvIiKQtTlKLwHj+LA46eOVEMP35
	 kkDh1GmJ5QMLBA6PUdAJu+Nwnn8q4dOJc4hqh3Kfisxhw0dB/pHFP1q6t2XMDVRlO2tsO
	 yzKK1jZzZLJaFJpff99y8kpIONJmQrj7302eOk9TV5WFkUWVKHnxIb2Wn7D0grCR7fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gPp6Czsn;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5444A606A32F
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 15:48:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5444A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gPp6Czsn
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-48e3b22e971so623557f8f.0
        for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 07:48:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797349716; x=1797954516; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zyaKW+XPFU0d6MIyrN7VOYLebB/Gg+hlTW0wON1P1ss=;
        b=gPp6Czsn0oC5bByLARJOl34B/gOLzcTnXouJY0VJxWMWeDuHcQzBDN6EECzDohFhuL
         DJe90+ShScE7tkyueE2NTtyz696a/xyW7hHp2xuOlPYgfkGR4WBkXEdViDvY2Mw9j5V4
         0XI/njJ4FIm4oHjL5yiYgiNip+ZUhrmfJwXmddhH16W5+iXBVjEvGjsWiHsJyU+cIBXT
         HLijbxCarXaWMEOkV2lL5zXeJhscq/HcA7v8q2Rps2+ht44DAwiDpeaYs3+8rP+Oei51
         M0wgvVRIg9Aw08sL953IIlonGg+to7SwoO0f7XC3t0VhisRcQpOErADP9E8ltZeVNPog
         V3Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349716; x=1797954516;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zyaKW+XPFU0d6MIyrN7VOYLebB/Gg+hlTW0wON1P1ss=;
        b=DEF0NWdsYL5Zu4PIk78qdK3b41a4luKJ4gmDQM8m+MNCplJjNPDx4nuWEFaRSYNJsc
         KkdjkL5PgAg2CJQU+DYDohDAc4ZuQUgnZFAHIFWG1GrR1Ud7bbAD4v8NpghmY7+MMtsh
         ftceOUTW89vgK0ExkvTq4sYo35ShpbQPc+JnuyHCp7uvsxoTprt2OJwzhHYMdb354NPZ
         QQqz9mTjuDijbcyUwsgQpvFwLmNCOFITP1rvTe+fo/y2coZNP2vrBLfrkc3QFfrO5Von
         LzFdOB83dflpgXQXbfdP4IaCzTKmyZ3wzBOSyc5hjbXtMhumhkRyqyT7TZLFvuu7nXq8
         QI7Q==
X-Forwarded-Encrypted: i=1; AL+hErFcSvygxjfKVfMDZIZ2y1bZxKJP27GwU5BkOOr6M0dfve7gR/mEpQ531wO7lrtLUyBtt/6jBhIXcX0Qc6RJ3g==@lists.linux.dev
X-Gm-Message-State: AB4q+uEcCVAEhp/ecuBkJ2Zd8oVS/Vo/xIYFk466ugsIYJvtldOXMh2K
	QFhKGloqaVdGjsUQe/DDQA1kULcOjkCoKO4myv3iUN9s58SWoTSky0H0
X-Gm-Gg: AZFdTZcgtVicSWqX+nnVidodVeUVBpG5N4KV1U85MhfDYcWVzMQ2AoG2e6d2bFvER9P
	SzClk7wK94IG0EuIihw/JCcgPG2xX0HRSLadgTFeWr5LrCYB8TfHNr4kOzU0NjlQlTBgdwXLQEc
	bgAwZTcQ0G2FPwAL1RpbeBjke3CA949sJsVczdGuQyJsIAanl7m+3mix5po8vZRL9mFTCHLX1Ho
	FtyAkyt0leYnoGrMXcilbOl4bSpEYhcvHjNXkcyZ2jnmQ/oKgXrVilWrRxX3kldvmp7BU2/QfVH
	IkaKQ9Hwns2OCVXE4ggVzE5nBgpCIQl/QWS6DyZ6Vgq8hjuXI8INbP4nTWE1wFb0SI9s4BHm555
	jNyxJaKoaCbR4SuAW/KwuWeddvKbP7UpeR0yP8Q/NQVRt3Jy8RHmZtqH29uZXfyxLl6E77ee5Em
	DpU16d+G/qDTTWGUANDfT6BpE5idECLaRL77lhj9hbfqu1vNt9FjADwpTDTb6OlRGlNFKA7FEcK
	rAwFAsBzEUSe2PiNkUxNUFfKwUISS4hsM8Xrda1fpsg4lML9FoBloOnavJZchtRJQUomN9zx1Pt
	I75aNUDAOihEJm+3cgrtpTbyd9l5218+dF8=
X-Received: by 2002:a05:6000:5c7:b0:4a5:a777:b5d5 with SMTP id ffacd0b85a97d-4e925da2638mr4658721f8f.55.1797349715581;
        Tue, 15 Dec 2026 07:48:35 -0800 (PST)
Received: from gmail.com ([2a00:1bb8:11c:be97:ba1e:b248:c516:8ce1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95802edbbsm4649952f8f.0.2026.12.15.07.48.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:48:35 -0800 (PST)
From: Stjepan Poljak <stjepan.poljak@gmail.com>
To: Jia Jia <physicalmtea@gmail.com>,
	"Michael S. Tsirkin" <mst@redhat.com>
Cc: Amit Shah <amit@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rusty Russell <rusty@rustcorp.com.au>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] virtio: console: fix use-after-free after failed restore
Date: Tue, 15 Dec 2026 16:48:21 +0100
Message-ID: <20261215154826.940299-1-stjepan.poljak@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214162436-mutt-send-email-mst@kernel.org>
References: <20260416233753.134082-1-physicalmtea@gmail.com>
 <20261209094722-mutt-send-email-mst@kernel.org>
 <20261214203840.863456-1-stjepan.poljak@gmail.com>
 <20261214162436-mutt-send-email-mst@kernel.org>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 04:25:31PM -0500, Michael S. Tsirkin wrote:=0D
> And can you confirm the patch fixes all the cases you saw?=0D
=0D
Confirmed. I built a KASAN reproducer for each of the three failure=0D
paths discussed in this thread and I ran them against an unpatched=0D
kernel, v1 and v2:=0D
=0D
  reproducer               unpatched                       v1     v2=0D
  -----------------------  ------------------------------  -----  -----=0D
  unplug, then splice fd   UAF in port_fops_splice_write   PASS   PASS=0D
  failed restore, then     UAF in port_fops_splice_write   PASS   PASS=0D
   use the fd               and virtqueue_get_buf_ctx=0D
  failed restore, then     UAF in virtqueue_get_buf_ctx,   PASS   PASS=0D
   unbind (fd untouched)    then double-free in remove_vqs=0D
=0D
Here, PASS =3D no KASAN report.=0D
=0D
Setup is x86-64, CONFIG_KASAN=3Dy, CONFIG_REMOTEPROC=3Dy (without it=0D
is_rproc_serial() short-circuits before the deref).=0D
=0D
I haven't reviewed v2 in detail, so I won't weigh in on which approach to=0D
take - just confirming both are clean against the reproducers. Happy to=0D
post the reproducers or review v2 if that's useful.=0D
=0D
Thanks,=0D
Stjepan=0D
