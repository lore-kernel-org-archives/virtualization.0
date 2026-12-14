Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275720;
	b=2TOSLj9+89SpDwHhIBicJBNAKUk4iWc5NT6Da6XurGYK8jgC+92cwoBYdfgsrYwefNdp
	 6RaakOIE0AJ8hy8dYLuuF7RwRgosXic8g4ogXom6CfxRrt1gfih+0Wu6sAlikHemc26K/
	 7VGb1KY/eMh/VIja0udBOSKUFX2RhwHESaxD9Y/1cT+RPTXMLN5ayBw4fqqhFXh6wgYm0
	 4zq3SYRDtXNjhwSenxjWFbBNIHqs8/326by91PoE8lOM251nVjqWyANIOwmHFLJIXQJQ/
	 Z36WNapdqxDfTv7Gf84aBpKFFPo/CWT6ZxeLPtZc37i/kpVkwbFvjnABOsdRhQiHRqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275720;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=QNG/1JSwPjdbDscdUrqJ6gj5tNuezNpOyKzIpEDCZwk=;
	b=wMUlOVlomKzZR7O9ByGLa1rRS/oSA6SIQbZ22N3jooZix8eKvI87m4Fp+uNqZZcCA18W
	 PhCLw4rMpxWiBWutzpJezyQPlilHXVWACZDSfwvAeVnqEhpqQlqQu/Q6YsP/rtO6xZNE2
	 LFCupAZJPjkVOa2fC7p80IeLW24SlXuAWHwQMHq4tDfPe0cozwCksVtEkIIiJWJb4fu36
	 cWSpY5XZXU6mfUxBX8DfqnasK+KLAlMjoHaJnVjl/PjdRc4pLIlIVvnUl9hki7gz3U63g
	 qWoTnZ1U3MUO0s+Mn3kr0HwuV/kZnGPvYNWsCKDntA86kaV0jUQvz6ZgZ/j4YS5bndw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=EvTgD9DT;
	arc=none smtp.remote-ip=74.125.82.225
Received: from mail-dy1-f225.google.com (mail-dy1-f225.google.com [74.125.82.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76650606A681
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 19:15:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76650606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=EvTgD9DT
Received: by mail-dy1-f225.google.com with SMTP id 5a478bee46e88-3869f03af6aso492787eec.1
        for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 11:15:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275719; x=1797880519;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QNG/1JSwPjdbDscdUrqJ6gj5tNuezNpOyKzIpEDCZwk=;
        b=ZygVgiBIA70kqeqq6DzXwo+gJoRQJgO/VFYV0nrKuBvqXPZEBpiqalNTj8d9jN65IL
         lAJJFYBtw8kIYBCr+Pd2h+gCBKEcxUJs97J+vibIk0psweroR3tIFDeuAsJdb2ApvMuX
         JKjRxiqZTNsaxji030nWmHKfQGwTE9a5Q+xl8RhaLbZ6uIkvwGg2vsBraz+UXyhdhnwr
         e3SGkxE0cMyuLES70FpmG9wRTLBeVUrSCNDtz06lQlzRpjuGaeMgr8G/PzrnRdsUYRcQ
         NHgeZaN4vGxvT6q2AgeVBvRCX11rFsUJ0WWOA6Ta9rMoPDoUbdzlASz9Mg9vepnqMcO/
         LRCQ==
X-Forwarded-Encrypted: i=1; AL+hErHlIGZN1V4LQMLriuScpKdL4sa0+fqcNcaffMj4Km07LQ/SaTXvpR10Ydqk08f04PoQyCzbDEDd4wQNhRKpqg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFmdCNRVj/lUOC/SsFNg3+Cvp22UWc5ZrglTHlv8pAlzxXVOH3E
	DSqQ9Rzjbd5iux/X30uMcvpW8CyLwFpveDrI/xCJhWliErvpyQ0h/QypQInCeQOvo12yU0zLHVp
	Cc+gtc0qmz7Byyx2nekTjEi0gtxX9TxBHIItOi88UHvkRWEkW7z+lXDD/M63qIXznPGV3WAu7JA
	wYrRCDX5NeuCPLvjeUoDSqaZm26Xg8mwKs+IItEJv+xRDWZrNhclmxGljOsvl49PheqVXWus9Ud
	jd11aJuMZnAurcNHIZE/2kNmmRnESA=
X-Gm-Gg: AZFdTZf/7IlB4gMlZWVHT7JN38DZAuV3/bPBesUc+D+cTrvxnbF18FdVEbRfWasGiFC
	7WfIE5cIelZVR4yU8X/53S104DRtbn6kKPqJaTZ7Isjex9jDb6rLrH+hVPvTHqYcTpGIk4AN1Gd
	uLA1nX8Msw+8T5bMy66Wd14TgZGKAHf5lhjNFMZHuiui7NFcWPJxRyHbjnFDbULWzKYycuI5kL4
	5ixoG12u+90UI7nBMn1KzK/hMeMeJAJBOPZgvKzdtSxDeMsty0+SL/3R8Rm9qnfb9h23U+2paWW
	lzqLYTryamOjwitZjXoNrdhzXgH4YbXHBcd6OXenGvC/1RRTg0tS4XDj/wmpkuJ469eLc6xJHU/
	9Kb/rLjdg/Yz3FsDNN12mOHKF8InyvjB1pMxV2FrALArdgl1yColuPB4USwABkcaAjqJn1R6kIU
	arPFYZY5Kx1ocPwvBElMac4DgCgf0dw+i6UnP69+mRtL7O
X-Received: by 2002:a05:7300:50ce:b0:386:a416:6c91 with SMTP id 5a478bee46e88-38a3733d3ecmr883514eec.20.1797275718807;
        Mon, 14 Dec 2026 11:15:18 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-389f770d717sm1052974eec.21.2026.12.14.11.15.18
        for <virtualization@lists.linux.dev>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 11:15:18 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2ec691518so271421137.0
        for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 11:15:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797275717; x=1797880517; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QNG/1JSwPjdbDscdUrqJ6gj5tNuezNpOyKzIpEDCZwk=;
        b=EvTgD9DTszOT0QoVXj1sBCNXWCK6jlUEk+wDkiwqsdNj/amPkOfwhGcBC0Eem/br7M
         VXUm1P/TqQJIxeMgB4UwMhhISawFGz3sWMrSwbp52AkXv767seScBfq6q6h4Yy8Ep6C2
         XKTEEfJ4jueYedNEGw7eRHVhaVAiW5udmkQhs=
X-Forwarded-Encrypted: i=1; AL+hErHBFBLD8sgYzSOnFfeAv5gdLw/Uh+3x/io60nz5sC+iCiORDS8aN1Ctlly1HZlr8hHJl4W2PP4+Z2Q5sUVZmQ==@lists.linux.dev
X-Received: by 2002:a05:6102:4423:b0:7c4:613b:2e22 with SMTP id ada2fe7eead31-7dbbd3ffa31mr1506137.10.1797275717438;
        Mon, 14 Dec 2026 11:15:17 -0800 (PST)
X-Received: by 2002:a05:6102:4423:b0:7c4:613b:2e22 with SMTP id
 ada2fe7eead31-7dbbd3ffa31mr1503137.10.1797275717040; Mon, 14 Dec 2026
 11:15:17 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261208070013.24933-1-jerrin.shaji-george@broadcom.com>
 <43522704-a79e-42f4-a77f-f018bdbd8152@app.fastmail.com> <ax79TPglCJCb-l2_@willie-the-truck>
In-Reply-To: <ax79TPglCJCb-l2_@willie-the-truck>
From: Jerrin Shaji George <jerrin.shaji-george@broadcom.com>
Date: Mon, 14 Dec 2026 11:14:50 -0800
X-Gm-Features: Aa3M54rp-Fz2t8lMCwGUVJ8xDmKT4pYPJeOU2EhyBD39Y91Q1AcFqfNGyIOgWN8
Message-ID: <CACKNADXDs2qCVdfD0EOYM_taWREiGw54fHQQq__eCEFFMOXBQA@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] vmw_balloon: Add arm64 support
To: Will Deacon <will@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Cyprien Laplace <cyprien.laplace@broadcom.com>, 
	Keerthana K <keerthana.kalyanasundaram@broadcom.com>, 
	Ajay Kaher <ajay.kaher@broadcom.com>, Alexey Makhalov <alexey.makhalov@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Mark Rutland <mark.rutland@arm.com>, 
	linux-kernel@vger.kernel.org, virtualization@lists.linux.dev, x86@kernel.org, 
	linux-arm-kernel@lists.infradead.org
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="000000000000b8e08c06629cdcc0"

--000000000000b8e08c06629cdcc0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 12:17=E2=80=AFPM Will Deacon <will@kernel.org> wrot=
e:
>
> Completely agreed. There's no need for us to bend over to a broken
> interface for new functionality, so please fix your hypervisor if you
> want this to work.

Hi Arnd, Will,

Thanks for reviewing the series. Before we change the hypervisor,
would it address your concern if the hypervisor implemented the SMCCC
vendor hypervisor UID call returning a VMware UUID, and the driver
checked it with arm_smccc_hypervisor_has_uuid() before using the
existing HVC #0x86 interface?

Thanks,
Jerrin

--000000000000b8e08c06629cdcc0
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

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
tJVewHuOmXgWQxNWV7Oiszu1d9xAcqyj65s1PrEIIaHnxEM3eTK+teecLEy8QymZjjDTrCHg4x36
2AczdlQAIiq5TSAucGja5VP8g1zTnfL/RAxEZvLS471GABptArolXY2hMVHdVEYcTduZlu8aHARc
phXveOB5/l3bPqpMVf2aFalv4ab733Aw6cPuQkbtwpMFifp9Y3s/0HGBfADomK4OeDTDJfuvCp8g
a907E48SjOJBGkh6c6B3ace2XH+CyB7+WBsoK6hsrV5twAXSe7frgP4lN/4Cm2isQl3D7vXM3PBQ
ddI2aZzmewTfbgZptt4KCUhZh+t7FGB6ZKppQ++Rx0zsGN1s71MtjJnhXvJyPs9UyL1n7KQPTEX/
07kwIwdMjxC/hpbZmVq0mVccpMy7FYlTuiwFD+TEnhmxGDTVTJ267fcfrySVBHioA7vugeXaX3yL
SqGQdCWnsz5LyCxWvcfI7zjiXJLwefechLp0LWEBIH5+0fJPB1lfiy1DUutGDJTh9WZHeXfVVFsf
rSQ3y0VaTqBESMjYsJnFFYQJ9tZJScBluOYacW6gqPGC6EU+bNYC1wpngwVayaQQMIIGqzCCBJOg
AwIBAgIMPhWz7TvgaemfZoJJMA0GCSqGSIb3DQEBCwUAMFIxCzAJBgNVBAYTAkJFMRkwFwYDVQQK
ExBHbG9iYWxTaWduIG52LXNhMSgwJgYDVQQDEx9HbG9iYWxTaWduIEdDQyBSNiBTTUlNRSBDQSAy
MDIzMB4XDTI1MDcyOTE1MDEyM1oXDTI3MDczMDE1MDEyM1owgewxCzAJBgNVBAYTAlVTMRMwEQYD
VQQIEwpDYWxpZm9ybmlhMREwDwYDVQQHEwhTYW4gSm9zZTEZMBcGA1UEYRMQTlRSVVMrREUtNjYx
MDExNzEVMBMGA1UEBBMMU2hhamkgR2VvcmdlMQ8wDQYDVQQqEwZKZXJyaW4xFjAUBgNVBAoTDUJS
T0FEQ09NIElOQy4xKTAnBgNVBAMMIGplcnJpbi5zaGFqaS1nZW9yZ2VAYnJvYWRjb20uY29tMS8w
LQYJKoZIhvcNAQkBFiBqZXJyaW4uc2hhamktZ2VvcmdlQGJyb2FkY29tLmNvbTCCASIwDQYJKoZI
hvcNAQEBBQADggEPADCCAQoCggEBALEshEPVB42Nx7znlkld6mdO9o5aLvCo8UddRY82LT1qGen0
TsRJt5DEKh709nHmIHw3zNZpIH8rb6r4a4V/6k81uNfzDAmFvZS9aFZoJpLzJmtzU6dRFPMHQ21u
xkRPbdOxGXyMdGKftNY5URsTq9//msSE879GGbxkZgt99GZHVLc7u5PyI7tJVHgQtWocziM4TcYM
UBhVd4hdsy5lIoKCYYTxWaOci/ubYq4pBrUHnh4tIMKvHyxSSofRGxkfcsJFgBc6dpmgPV3VTVy0
9gSfxJqUOuv9KPyMMZgObCih6BBv5rhjgW+seqiRSFxDnjpEMgx6hOlqX9f4AQFVHBUCAwEAAaOC
AeQwggHgMA4GA1UdDwEB/wQEAwIFoDAMBgNVHRMBAf8EAjAAMIGTBggrBgEFBQcBAQSBhjCBgzBG
BggrBgEFBQcwAoY6aHR0cDovL3NlY3VyZS5nbG9iYWxzaWduLmNvbS9jYWNlcnQvZ3NnY2NyNnNt
aW1lY2EyMDIzLmNydDA5BggrBgEFBQcwAYYtaHR0cDovL29jc3AuZ2xvYmFsc2lnbi5jb20vZ3Nn
Y2NyNnNtaW1lY2EyMDIzMGUGA1UdIAReMFwwCQYHZ4EMAQUDAzALBgkrBgEEAaAyASgwQgYKKwYB
BAGgMgoDAjA0MDIGCCsGAQUFBwIBFiZodHRwczovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0
b3J5LzBBBgNVHR8EOjA4MDagNKAyhjBodHRwOi8vY3JsLmdsb2JhbHNpZ24uY29tL2dzZ2NjcjZz
bWltZWNhMjAyMy5jcmwwKwYDVR0RBCQwIoEgamVycmluLnNoYWppLWdlb3JnZUBicm9hZGNvbS5j
b20wEwYDVR0lBAwwCgYIKwYBBQUHAwQwHwYDVR0jBBgwFoAUACk2nlx6ug+vLVAt26AjhRiwoJIw
HQYDVR0OBBYEFNzwlIsT9G1gvlN4ZOxVZ7f4sXZHMA0GCSqGSIb3DQEBCwUAA4ICAQAtTYRRcLyf
LMvrD9X6SJ9UZZS4lgzWxoHEwfB1/CRT/psbN0XeIpxt0xizQOgRhO3HtUXW4eCXJwHkkHhwC9cf
LGZATJH5ylsg50WBC268I4jAlx610gdnmBX4xlJhuqZZvyhKXbyB9KaZjyHPJOhpbyS7ng/L1Hz3
AbkyBj4Il5LQIBG8HULDlUYmDXtzZUa+OcZhsYQp0O1j+sLG2jCSMM3d6q/VnPn2AKWd3r/SjCSI
DHIyCiCZDUZNoNh+yWV5MEvLmD5qPvv0MUkWu1I9GQmgJheGqVWCEmF/T5vnYDmztgZ/rhTILUb4
7Ie0RK91y1hHj2gaNqY5uA4mPMM+CAN56o+bgicZ1eVyjxdf/timEkfZKsj37HHIwgdHFEyiveu1
5ITN7xWQg8a2Q+Ld4HL45WzMWAXuDSJjFpDdyY6WuWoHOlRFHvPAXd4yeNGrh6+WlAaps9qL3lHj
ngnA2OU+Qp0SdBjQ+xiR2axG6cTCYq3UiweEn76j0ggkdcETSHaGr8zG9MQhGJU4tHzv9oHvhqmi
uISITvK33cxCY572OYyWqYPrcpzjBmoRBhcBPF3VBU10MquxE/wI15PGYBRSwKhd7+UcBOnskP9K
XcLEu/gKuSOZ0Dw9nDx627ZkPeoZ6VWzZ6kSY2K9FQHSIFOtxJ41KNVDbG40jnt7VzGCAlcwggJT
AgEBMGIwUjELMAkGA1UEBhMCQkUxGTAXBgNVBAoTEEdsb2JhbFNpZ24gbnYtc2ExKDAmBgNVBAMT
H0dsb2JhbFNpZ24gR0NDIFI2IFNNSU1FIENBIDIwMjMCDD4Vs+074Gnpn2aCSTANBglghkgBZQME
AgEFAKCBxzAvBgkqhkiG9w0BCQQxIgQgLSAy+troiFpICnpxh0TtU7eWCwsnWUX3H9CCYSdFfFow
GAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEHATAcBgkqhkiG9w0BCQUxDxcNMjYxMjE0MTkxNTE3WjBc
BgkqhkiG9w0BCQ8xTzBNMAsGCWCGSAFlAwQBKjALBglghkgBZQMEARYwCwYJYIZIAWUDBAECMAoG
CCqGSIb3DQMHMAsGCSqGSIb3DQEBBzALBglghkgBZQMEAgEwDQYJKoZIhvcNAQEBBQAEggEAkB/a
jPiz2xJhEM4CkD5CwhsemmlpaTrNHWDRlfsCPa0luT8YHl5mT6/W3yJxDTeL1FUzMOZPUa2+gVoA
BVcYHDUoeC1V49XoFTLvKo070gejUAEStZKthRyKFKRVaIVOZMsoze7M+54UZTpaom6MVxeMMucR
Q2z3OCrpriSsxMtPx0+wzPLUYQXw5FhZyBNWIdxyBgpRBHQtcjvoPn3SwfgV+nB4RF/PjxmXGMiC
yGkKA/XPibC5rRo19r1/tuhkYI43Te6GGPC7+TeNSYxaDOf+Z82eXkDg6pxHDx8fUgCKZXm0Kvds
UOQ0Yr0BA1SXM76+B7yaX3I5gBTTktOCuw==
--000000000000b8e08c06629cdcc0--
