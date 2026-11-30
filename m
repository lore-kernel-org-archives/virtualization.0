Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=140.211.166.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796060436;
	b=rtKBt+Bu5hXOw//0ZOsQFsClOvRCRHg3vL6ekOAwYem6ZDYMsjOWx0HgDfWpDbdveo1u
	 orluQVO3K+A8pL20nojVt4SAH1zOr6kvPb8jvgSrgYYr6bmB1Gh5VSwZ7QWcAb/LhuZ56
	 6uVzSZFc1uuCX16YAassm54BRHkK4402RXGJh+afa5A4zma8YeqBt6be+LVfjvErDCHmT
	 P+mB5IKEHJXRlaJedzpYIofGWFYIQGbOuRCKPKtJegm0g5jPX1GQq+lKFqu8bWpb4j7bg
	 8+8r+FwrrVPF9gNZ48Rj0v/xJriMEZwaeRDpZDDz+G/cns5xG/YoRztwyOGknxpF6Cg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060436;
	h=Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=sEXP+2OQmCsvlwiOjXo4zj+/IfN6xvvsLAriaFptYII=;
	b=wqAN+JG2lnt+VpuunflFoWsza5w3KkYJFLHLJ8T/apSYS8KfZ1SMWWzqSNqzrixfConh
	 3cie9V5/jd3IjSKM3G97yNYwYn/PjCpjSupqnErQwjiGdh2U+I2MCgdsYCv6Ywuj9XrvD
	 B89aTBjtSPFjteZjKvjQcME2OPgOQmQ9DcctyzptzD+Aqn29iIsHjxhTD24CnulsLGQPt
	 iSgeO6czN73IcdWMYEY9yVZAS9MlkbLlnReaI78ppS6TJNaPNav7w7QVVW1w5yl6yy0mv
	 cWX84YK4pimyjqo42AradTp1Amxt94q84CzkZ27hIpbgLvGZUcA2rJD1SW4dPj6syOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=J16tNHQG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=140.211.166.133
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73DE1606A682
	for <virtualization@lists.linux-foundation.org>; Mon, 30 Nov 2026 17:40:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=J16tNHQG
Received: from localhost (localhost [127.0.0.1])
	by smtp2.osuosl.org (Postfix) with ESMTP id 1E20340185
	for <virtualization@lists.linux-foundation.org>; Mon, 30 Nov 2026 17:40:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
X-Spam-Flag: NO
X-Spam-Score: -0.35
X-Spam-Level:
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id v7fRVT3y9lFl for <virtualization@lists.linux-foundation.org>;
 Mon, 30 Nov 2026 17:40:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 22C6B4016D
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip="2a00:1450:4864:20::42c"
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796060435;
	b=h6LIKVXdUMMgGhdWqyGG9guExjA3uSzKRWhALliv4ULhc+ia+7O4IneREQDrgSe/HqVy
	 x7ph39ci8NQVm8WWqMH+yYsl2jDe/r9gNJLOddbYD50SAVuva0y6mKNKqYMUnQMBvZIIy
	 FY5uPO6MvG+zM0Wt0mDZr51FaoyxfizXh0CpsHhbQwxQf6XfdIG34apa8cZ7+Fei/hmT6
	 RCHaxJXRA71EcALWhtO67AnLdqyI7Q4jCxI+e8+QHjFFTxkO1cX5U3NnSOm/fAthWgFuS
	 s3XVL0FD3rpW3HhfIkWx21kTdnugzjWD/7Hfo7QM0TDR9yEQvo6v2HC6C0ljyz6e1Ow==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796060435;
	h=Received-SPF:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=sEXP+2OQmCsvlwiOjXo4zj+/IfN6xvvsLAriaFptYII=;
	b=c0Qc65KHx35JTaTE8ArYBqCTm0kUEN6e+8XU+rO/zdjRZTduYxRvQVp/6jaLlhDAxQs5
	 xz9/rpI3NxSd0QNERFNxtQnPmJ9380vYEtA6S/cV9ihwXVMdzW/bl3pu77AGdu4fE2W1B
	 uOzmuVA685YdnAn9hs91ZMAnuGzSg/2VirTNSX7xQMiKaJlTY8jH4rFuIXlm4xlcNXvhB
	 hA11beqLqLZLJQW9YT8c9mPKBu4VZcadTasmtcpohMUfWw1SCLUB6vcE4+GPVFbB+v68P
	 O2T3FjJLlhDZHdskDSSYeaEoaWp7HNfVs/S3yfz2Thf/nXdriEInsDuf1SUt/KgNs7w==
ARC-Authentication-Results: i=1; smtp2.osuosl.org; 
	dmarc=pass header.from=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=J16tNHQG;
	arc=none smtp.remote-ip="2a00:1450:4864:20::42c"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a00:1450:4864:20::42c; helo=mail-wr1-x42c.google.com; envelope-from=ukleinek@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
	dkim=pass (2048-bit key, unprotected) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=J16tNHQG
Received: from mail-wr1-x42c.google.com (mail-wr1-x42c.google.com [IPv6:2a00:1450:4864:20::42c])
	by smtp2.osuosl.org (Postfix) with ESMTPS id 22C6B4016D
	for <virtualization@lists.linux-foundation.org>; Mon, 30 Nov 2026 17:40:33 +0000 (UTC)
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so9830990f8f.0
        for <virtualization@lists.linux-foundation.org>; Mon, 30 Nov 2026 09:40:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796060431; x=1796665231; darn=lists.linux-foundation.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sEXP+2OQmCsvlwiOjXo4zj+/IfN6xvvsLAriaFptYII=;
        b=J16tNHQGezSgrNEYm4P6YmiBCHVQroBxD2BjFSVZyWrLfkUGSi49H51aHY5O1QE3kT
         6o7nz3mYpK14OyotJeaTVhlgBcMzf7U/iNQldqVIjRdeLP8Gs8c6OSn8yoIwGLVfQkBq
         qbl3xPGpHgtwfCfbfhg2PoA0gC7V/kpeLKgoGkK2c+sQNOSNb3M7h4enk41claSbwwu9
         zsiBsCHWd+PA/rblC/IM1zMlJ0iE00X8iCB0KO165VJEYDSCOBi/6z54pSysnJ+Li0C3
         PNbVVg06gg+GDLMi+WTOKUPcYKZLdmc6CWdOTxVETCBPvOuK6b8dY9GhmToz9nMrpP19
         CyHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060431; x=1796665231;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sEXP+2OQmCsvlwiOjXo4zj+/IfN6xvvsLAriaFptYII=;
        b=wU0aw970w02uGIP1GW2764B0X4BWNcOA3bE8udswQhEif7kFB27zkto1q8ryycEc9w
         MPcqPhhv8HykRAXAN+Vk/vrhJNAf6IbpJTsmsTzZfrSDpBbfzfRmgrBerOqSXKXqC2Xf
         X8nW7MnyQ5bVy2SiQHnxAFMTFFdVVAJuw5zFYDly4s/Ae8EuTpvJmnX/XYQmXfORYVv8
         6ZKLvLMTwqomL8PyrMFkJVgmZ7GvYoN4nHEZGMC5IevJ1git+nkLQElBbdKLPLccayFU
         MknBq4fDhImRyJO0NKopH57Sogdq1YYSCIio7drsnadEOR7ks1ilt2J9eFiR9UMa7FZI
         QFXw==
X-Forwarded-Encrypted: i=1; AL+hErHmZuCR6M1mKFrDrAT2p62cuo4n751ALSeZJkaVWrL7cO4zbdLRZMcs55ux9tXA5LOXxtGP6ifB3WCed5oi1Q==@lists.linux-foundation.org
X-Gm-Message-State: APuU4Z/mqgTZNmfXbdv+Lqq+yBpkPCuTE1OCJSFEWVwWbUCLlQPEtaAY
	c8V7Gu8ZlyWphpL8VHT0u6TBdjIJ8urg6BIsLTAEwVxHeJg3wNVRL72IHb0qCUX6iF4=
X-Gm-Gg: AZFdTZd9n0erAUIC6iWkgAtBcaVTwbaJ03Mc6jMC264uzWTcS1P85cEdEDAKJXforGv
	7wpVUJjMDOOGc9JU47HI3zx8aLH1XQ/03mNBVr4Gm8grByGJg4ioKUVU9dWhxz1D8cy6ueVaK6O
	ClFoBQXWUs1GXqxXVTyC23koZe9ka3OYI6atgJbMlWe4lnmUxirf50RuA1Nh/B+c7SJewv9pV2u
	jYhWIxZqGHx63VYYq+hmSQssoIKjRYSZLkSUY4IBV2ZfPs0sAGdnwglkvcKN/3oq9J1DgDf7Dmf
	IWtLbZ8Erw2YyALBEjRkTyH46AIB3Wp/+uNvq/Q1WInXKOoJZYSvGnqOcMxeQ4+vSCdRXPx+/3p
	Dxrttz9r7LFlCcukbdfWr2onu6bFbq3Oerr6zvtrLjEHgW8gglBrtLHqA3Qhfwm1o43UBIgKoBN
	TjREL2NewnmTn+kdwgV1J/KUcSAklikoFJ/z4qsuNfO+Qr+1noXQRNdlDuLgAShBeLteGhkarLO
	14mmnYGsfsrvl9ckrn//0YiV68zFGX81GcRXU9ymniHqIAY7RckaMDwMBdwpVgf7D9sh9OmqsG5
	LxHRQOqfrblN5+L8YxDnM2GlsfcngH0onD+DsXqMjtj5Fy4AutVNjvUeaP1T8C2Vq+7sGWblqnC
	xXLdQxsaZGOU1w8kG
X-Received: by 2002:a05:600c:b85:b0:4a1:f720:74cd with SMTP id 5b1f17b1804b1-4bb8892ca5amr686724355e9.24.1796060431046;
        Mon, 30 Nov 2026 09:40:31 -0800 (PST)
Received: from localhost (p200300f65f125a08442a8896ffafbf0f.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:442a:8896:ffaf:bf0f])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bb884b39b6sm879800775e9.12.2026.11.30.09.40.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:40:30 -0800 (PST)
Date: Mon, 30 Nov 2026 18:40:29 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, kvm@vger.kernel.org, 
	virtualization@lists.linux-foundation.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	david@kernel.org, elb12345@hotmail.co.uk, eperezma@redhat.com, francesco@valla.it, 
	gubin@cmss.chinamobile.com, jasowangio@gmail.com, jhubbard@nvidia.com, 
	karthiproffesional@gmail.com, michael.christie@oracle.com, oss.patchbox@gmail.com, 
	sashiko-bot@kernel.org, shakeel.butt@linux.dev, shunsheng1218@gmail.com, 
	stjepan.poljak@gmail.com, syzbot+0f659760bac1ecb01812@syzkaller.appspotmail.com, 
	virtualization@lists.linux.dev, yigejiang86@gmail.com, zhaimingbing@cmss.chinamobile.com, 
	zhaoguohan@kylinos.cn
Subject: Re: [GIT PULL] vhost,virtio: fixes, tests
Message-ID: <aw20CBoztBUHo2O-@monoceros>
References: <20261130105008-mutt-send-email-mst@kernel.org>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="vh3zhuhpbt7durcn"
Content-Disposition: inline
In-Reply-To: <20261130105008-mutt-send-email-mst@kernel.org>


--vh3zhuhpbt7durcn
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [GIT PULL] vhost,virtio: fixes, tests
MIME-Version: 1.0

Hello,

On Mon, Nov 30, 2026 at 10:50:08AM -0500, Michael S. Tsirkin wrote:
> Sadly, a bunch of issues still left. Working on testing and merging.
> Notably vduse is still borken, and v3 of a fix just landed in my
> inbox today (/facepalm). Doesn't seem prudent to rush it in, though.
> [...]
> Uwe Kleine-K=F6nig (The Capable Hub) (1):
>       virtio-pci: Drop inclusion of <linux/mod_devicetable.h>

While I appreciate that my patch goes in, I'd expected it to be merge
window material and not go in this late in the stabilization phase. So
if you respin before Linus pulls for further fixes, feel free to drop my
patch. (But then please schedule it for the next merge window :-)

Best regards
Uwe

--vh3zhuhpbt7durcn
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsNtQoACgkQj4D7WH0S
/k5uTAf9HLjTl73tvN0lzsqLISGnk7gOT/o5x9xJczJE/xJWJRYuRv8kKFnoFugT
NMypzr6czofUotzCmIQaICxLCmJpErb5/z+9w0QJ4Debrtbjl055YsiiJzxRGgcB
AdFBboTuGCPI78a8YJp59vi38fwGaXt2DKaGj09H5E04jMjIQl/DbE3mycgehMJt
zibhxtHgksEFJ55l4jbHhtSgoT3FoNukikJu4qn+uC2vruhv5pUg1AICO7wEzNIq
y65j9kF+n5qI1o/Nm4sKbxmpl3OYERD5hthM2+tRv42YaqMGLFYY6ty3DVxXHcQQ
HmdwU2oUM9lEkiN4Sef96k6W01p73A==
=aFay
-----END PGP SIGNATURE-----

--vh3zhuhpbt7durcn--
