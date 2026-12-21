Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871975;
	b=LRWuJarWX/J7hO/VBTbwgWhChdhlGWP5B5YVMZ00FmD26L0Co1KdD1bBgeieJDZO2s5B
	 L2o+wOn2Ck72oJ2/njikgC/Pn9fzDeYCMWnyydOS+KI4D+2h9ClyATmIiF5lQr5eBkxQI
	 RoC+Xta9Ewp8/uj1kl1Jk7SM37JuKJ9l8TOz9GDuF9cO7aDEaicjilVdyTjaGVzmLX8Ly
	 e4Uh2+BkQ+oK5mV09BYLUSBGmU0Fps7ELTPBflb0IqdTQCksKL0NxBDZY3GZnZfsyM4G7
	 b3vfBVB9L3/0ab7xdC45lLuh0tDmVY6Op185vIdorFIakGkoP67L7GK+u37IomgpMvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=cT3wAQapnXNSFzQLL03Tsf2rJrK72lnSIzV5Z7EfiIY=;
	b=Y448J7rKP7W7Z0BX7PLQvnA3MQNI0X9NQ2BBFpz8MElhY6+FX/ij62IXsVEApRD8Q89f
	 Q+ZdDpu+jabhMN51oH67Hgzyvnd5ZLwF9oeFGv5QlnFQvhHzeQGZZiAFt5uWtEFAy57wT
	 NuX3kxPbdKr/QPMpnT73aLX+jm5LrTNnj9bml11+0vvObGsoC3u/76qa6zV9IS0p0Zxx5
	 Pvlk9N4yXlhZPMUkCZ2aypgPLBXKXfhGfM02jS6al0pYvdJwF3S3N0ix9sC+RFCL/lMMp
	 L44L0YNTpdiloeZ0Ukv/pOrR27s6rc9ITY4ipRAdw/6FTJntFdpPkFoW+GR7VcW89EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iYSJhXTd;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65172606A330
	for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 16:52:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65172606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iYSJhXTd
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd999df950so31693075e9.3
        for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 08:52:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797871974; x=1798476774; darn=lists.linux.dev;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cT3wAQapnXNSFzQLL03Tsf2rJrK72lnSIzV5Z7EfiIY=;
        b=iYSJhXTdO0/fmDobD3HE8ay1MbGErGTiYIpJ1MQFokzMCll/EWQKarQ2M0JASwrLra
         Z1UYcGyysqQ7Nmr1owM2LX/P3Dv7zeGb7KnFONUgiICnELpsOckWvlL++ZDlPGihcZaJ
         NISQz1q89TjT729UroNB04lKeXGgKngMHF2Q7kmJrwnLUQujFILoV48M+eKvA0MEyrA+
         fcn/2ogN6H1zxkCGBY/IBvA6o9TuqCxzhf6zFk0H+l8ahnI4szuWxBlABAdT+GECsFDj
         h5ckVtGGXx29RF8oQwBjsLO//2Gfvgts7v9ccJpTNpvL610SmWrsPmcSOXAnX3jS0eia
         ugZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871974; x=1798476774;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cT3wAQapnXNSFzQLL03Tsf2rJrK72lnSIzV5Z7EfiIY=;
        b=QA1KLwPsMu9W6remsySwDBCdlHPez7bI1EngA6VoC8hOkfphFsxHtg2kNzgCwukFPc
         x/2HMK5HGz7HZCr8yxB98pcBCubNPsKgQLy32zbCS7vTzOe/WAwXKy0q3EJ5LNqFlL7A
         wchRTVp6VQWhfPINyFNpZQq1JSsvr29fMPklaTl7vhiisHtl2u/thkEIryAfwQTULG2Y
         9Az3pPzjSJAlS+naKv///cawlvqp4hzJTYn2CNF+jJVur9I/qrq6cL7P080s5v4PUdGt
         JdRx87SyPXPx/CrUXyPQ3DKAbvQVX4PSh6FjtsmlH3Gejogxh3wlO+N+4XT+GWXifbp6
         jCDw==
X-Forwarded-Encrypted: i=1; AL+hErFUG8LdSIHLdGAYog7fUKePj7WadD/EIPcq1XVOpb2MWdXwhDzWmhxKqAdBvey24TB92FZPHjfSlNoOLpgfRA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEdBUCG8d/8y79Fg5+DT/djFz6HVcvGpsCfC7NyCijxQZiQCZu3
	puR3tH+hhRXO6qPwuIUgG7JRrxN7j/07clwImr8iBIoK33QKVUMq0KHB
X-Gm-Gg: AZFdTZfbdSXCS8f+pd3xHVWCkWsfM5j3XnGYMk0N8GXi8Tug43/4YYvMcU/W4GLWe2Z
	hE/QxpIQFY16O+JDGoXGQyy4o+A+KdqgXbGsUqRxjWSCzwiE/S+oLbGr6lpRbs3PCOuP9ls9Zj5
	GJlmOhyprUT97SApuL9YEc5VT7xFKAg5NhaMUXJ+T51KSTO45TRzBHMerLxhd3IaCkkooKgLHPc
	cF25DK6gAkrath75O3fnN4Eg8PycNj/kwjylLGXQN4yjd+x7YwPIu/QsNdRY/q4OfEDuSQ2uDbo
	6jnjpy5rTZGecqK2aPFqXOsTW2x0/Id1el0LMEh/kHDOMyjYKQO7nuS7pddAzYXbMH2qqvW3LYh
	ZSnqPQtubL2GB6xqx46pfmc8Cngb9r4UwdUxzHXJVUFeC01b6XgK+nEqlBLqFHSRdz1+xkEUMX4
	ns68VghSd4nNqL4KM5/NGhTIfeZoIi5/XTp8L/dQVaH0MoJhLvrzpb4+2l5VFH/SZ4QHloennz8
	uLO0az/H4ZbVEjO89BZ6XtA1ALzN87Tzh/PxHe4gVx2/+/ohz0qtWCh7qlgOiwLtGax21vKz3rU
	pLueG/HHcx78BO1sEvxR5YukZJ/iX0oDEG1mwmPWGCUNS+Vekzcv8Hzi1A==
X-Received: by 2002:a05:600c:6217:b0:4bd:bc0a:46a7 with SMTP id 5b1f17b1804b1-4bdbc0a4700mr88504905e9.20.1797871973496;
        Mon, 21 Dec 2026 08:52:53 -0800 (PST)
Received: from gmail.com ([2a00:1bb8:11c:be97:cdc2:dbc6:14fd:11e3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcd7c8fabsm4984495e9.2.2026.12.21.08.52.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:52:53 -0800 (PST)
From: Stjepan Poljak <stjepan.poljak@gmail.com>
To: Andrew Stellman <astellman@stellman-greene.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] vhost: limit indirect descriptors walked per chain
Date: Mon, 21 Dec 2026 17:52:45 +0100
Message-ID: <20261221165247.429163-1-stjepan.poljak@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211142516.94046-1-bugs@stellman-greene.com>
References: <20261211142516.94046-1-bugs@stellman-greene.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi Andrew,=0D
=0D
On Fri, Dec 11, 2026 at 09:25:16AM -0500, Andrew Stellman wrote:=0D
> vhost_get_vq_desc_n() follows NEXT on a descriptor that also has=0D
> VRING_DESC_F_INDIRECT set, and get_indirect() applies its 65536-entry=0D
> limit to each table separately.=0D
=0D
I traced through this and can confirm the bypass Sashiko identified.=0D
Basically, the fix was in the right direction, but it's not sufficient.=0D
The problem is not in the sheer amount of indirect descriptors but in=0D
the fact that main descriptor table can lie about the size of the=0D
indirect descriptor table.=0D
=0D
So for example, we can agree that 32768 INDIRECT|NEXT descriptors in the=0D
main descriptor table with a single entry in the indirect descriptor=0D
table would pass your check. But the DoS problem is still hiding as=0D
each of these can say that the len of the indirect descriptor table is=0D
1MiB... So you can have:=0D
=0D
   main desc table                        indirect desc table=0D
------------------------------------------------------------=0D
len =3D 1024 * 1024 INDIRECT|NEXT ->        one entry (16 bytes, all zeros)=
=0D
len =3D 1024 * 1024 INDIRECT|NEXT ->        one entry (16 bytes, all zeros)=
=0D
...=0D
len =3D 1024 * 1024 INDIRECT|NEXT ->        one entry (16 bytes, all zeros)=
=0D
=0D
The translation overhead in translate_desc is what counts here: the=0D
guest can allocate all of this, but the translation of 32768 * 1024^2=0D
bytes (32 GiB total, ~33.5M interval-tree lookups at 1024 per table)=0D
is what takes time.=0D
=0D
> VIRTIO 1.3 2.7.5.3.1 forbids setting INDIRECT and NEXT together,=0D
> so a conforming chain has one table.=0D
=0D
If you follow the virtio spec, as Linux virtio drivers do, you cannot=0D
have this kind of table at all, you cannot have INDIRECT|NEXT chained.=0D
In other words, you can have something like:=0D
=0D
   main desc table                        indirect desc table=0D
------------------------------------------------------------=0D
len =3D 1024 * 1024 NEXT=0D
len =3D 1024 * 1024 NEXT=0D
...=0D
len =3D 1024 * 1024 INDIRECT ->        one entry (16 bytes, all zeros)=0D
=0D
However, the entries with NEXT flag have one common budget for len=0D
(you can see this in vhost_get_vq_desc_n() in drivers/vhost/vhost.c),=0D
but the indirect one has a separate budget. In this case it would be=0D
short-circuited and one indirect table even with false len doesn't add=0D
much overhead.=0D
=0D
So, in my opinion, forbidding NEXT|INDIRECT should solve your problem.=0D
=0D
Another approach would be to do a similar thing as with len in main=0D
descriptor table, have a common budget (not count individual entries,=0D
but their cumulative len), but I think it's really not necessary if we=0D
follow virtio spec.=0D
=0D
Regards,=0D
Stjepan=0D
