Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717358;
	b=ahullaZ5rWl2OQpQkfjdrCOXFhaGmEq1vQFxTAW4PQy3I5JD37E6EowZW2BQd5Rb7Aow
	 v0dUk8ydBE4NsHIdw0nHfGCEHYZQ4lFOllTo+doynhytrhF6nFiTcmDrZMeoCmiGMHj7f
	 PMcZ7xgVXRyv6vw/YuKgNmEA845/xntEku13gDb9e4zZXvhwq79mZC7xOVljUrH0NGe/5
	 53rTWXn8KIujC2LPlphZqRFTK3FnLzakX1alOIU+4FWImPlVvxLTPUDch+5W61KRHTfDG
	 sfeol1LmXZUfkz++D69eLHHaiEETjNqKnBvZvl+psAN+C6XChXgFyUgP6hWgrvr3cyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717358;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=+MXjfHjTevP67XkEvhcasx3PegmajmX5kyc8h+2iUIw=;
	b=tXEPgrFNYHW45GTqiqyz+QtEWplvj3jMYhB46ri3YEV6S5a4k0IxHZz6uc8we0STFhS+
	 LQTaY1rH1F4rgJo7lyFHnYe5/Vx1SlnRdEg/+PVbt9kvQkWUevO1jS7Txhh12jxlLtguH
	 8UQJSjR3P0NKK5Qx6EnYWRH+VK6+GFmyeYw6Z8OuNbUnmq4An6kI51dyC6SieRCO7Klii
	 E6U1aGmjNILJX4+2e2eYQRRA9eUNYgVjYJzBpGlYSerfvd8vF7fGUE+5N54J1aotfrXoI
	 lKmTVD5bQsZyvuwEBeICDXqLqxZIQpsMdMJIcBmzin1bP8CUbn8xJH2KqceSkaxcrTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=G4ZSKjBE;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=aHFcEYtG;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 798B0606A32D
	for <virtualization@lists.linux.dev>; Tue,  8 Dec 2026 08:09:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 798B0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=G4ZSKjBE;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=aHFcEYtG
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 636DE14000ED
	for <virtualization@lists.linux.dev>; Tue,  8 Dec 2026 03:09:16 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Tue, 08 Dec 2026 03:09:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796717350;
	 x=1796803750; bh=+MXjfHjTevP67XkEvhcasx3PegmajmX5kyc8h+2iUIw=; b=
	G4ZSKjBELVJPKRFT7Qbti0oKSDzCkUiAe/c6BfnjZkCY0feinfX8KhhSyDSajRvM
	DsgGPPVqaOPgrxPSRXVD+NQihrlVqdu/frDWiaQ0Zy8RD7UuASM2YYl4XbZ2UjCT
	ebE2mWT2h7CiowVgDeXPVbeFOcP3Ur2W40kD7lmLjaxlyXQGgkBD5Xdhjz6q692V
	FQT5hVTuE6ZL61XDIrK6mbSUmX/683vTakK6+JRqIpQogK5tnz2GGLxfn1TuSbmY
	N7L/lGlU9sFxIQr7d6wccjz+0AzQEeTVkOZDxej6RgXuVXiDT1kuaeTLauGHpgKl
	FlN+6bNUROQmR8u4oXhzag==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796717350; x=
	1796803750; bh=+MXjfHjTevP67XkEvhcasx3PegmajmX5kyc8h+2iUIw=; b=a
	HFcEYtG6Q+VKzP/UDJ+bZSgQT6rCr3LU8sWy2c5dqmu9gL92PwoltQGNQrtxVaH2
	/J9g16vou8LsZO2DqA6aAu2wrzIzG2ypVtAOmoHapx64DhyuK54ZC9Nkqd6oruIu
	+oXaGFOP6OCh1k9cD2ZpJ9ntS+5CqdJCb+usfCW0wVNKPAWK3vit3ITzvoE1rdKW
	sRNRI5qUy++VayEbg1pa8gOU/54SLAy0YfkvFPr/Be+U7IPiPsJgdqIin1ZIwnX+
	EW4wvlGwARqTNR0CCAdGEX5RI73hKWTTMxHJQ2YVjJeIRsPIi+aRpx0NQGVCRBgQ
	NWIWXJkq/fuENHoBkcVoA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796717350; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PHZpcnR1YWxpemF0aW9uQGxpc3RzLmxpbnV4LmRldj4=;
	s=fm3:rsa-sha256:tJG7UIqIg42Fulj7gx/8NybAaNzXKWKqSRT1nJZKBK1aAKj
	eS2DlnuWJUDZUnChj2NKptcd+Ft9dK7MvnT3/g+tlqhOM6EPvw4ijQrerjIThZ/b
	4XYFyENoNhSsN1fFXUuvlas9PRukFVGIcDx9tm7nVpTTuk54qQGEm5ua4xZI7uiD
	QmXOKxpOYOerlSqXa2k9W8Oy1NUb+fb+YDOmtZjGyELDTLbaYxPjtokv3mPRF0je
	1K4NIY+AjTfiuxfKfFGuggfjtcuUH0pANF+w7c6H1DjCAqyheLecfaJew2QJZI0t
	Lhenb+t5XpiB+MzA9UXgY+iWwZY1LqSwKMV03pw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:GEQBFrIAMlQxhmcgQMkYYp492q8taL6iTjfwpAz8RFo=:Sj0nMshg6n9Sn53f4qRx/BfZS0uFAt9KZTHk7YLieFE=;
X-ME-Sender: <xms:IbsXa8x4pxWgU9deZ7sPrn64B64Uv1uKMS9hLypwscWtlXIbhSBXCg>
    <xme:IbsXa7GKdM5VZ_lSX6T-qyn0mwE9cVKTGbchGLUvTAH7-tEu34DahRBUEH-HqPfC-
    G_ir1zmyCC4psB58-NrGv9Ant5FJJxOBXEoNT6GN6ZynvkhwU2AugML>
X-ME-Proxy-Cause: dmFkZTFm+qZkoujYaEVBKd0I8OmFf3d/go7KI+tRsi9xCTZpULhltAxLnIMn89oAm4u+nN
    xABbWgRDvEmls7QJKp4bXB3n5vr6q4507eGYaJUQG/IG3BQV+mqTRJv+K7vY9zO2oCl0FV
    KN2v5MR7PZBcoFVlgVoB751jnGgMbb0LXdy31GK/vzs4RXvetALyrngo8Fjbc3D2wJOgOD
    ilWO4oAhyP3kUcpfuXJx6+3WqtB4pjBZvhR/A08HcEP0rebIDovBGI1w5jUyt6BgIbGF+p
    gTtjLa1OGE2NJ72h/oEcrmAWHtl7ZNvjL0nl5UABkd0A0xqp/Osv6AhjIZPVyV/Ti+zVdl
    nqDbwKTcRt4h3abugTS0bqV21pNZ+vT2fHyIGcBjvLXm5RZ5Fzc8BT6eNIrIvd58WUjJq1
    2bVwc3+ZaV5quvj3BKIrCrfqK8W4NZKV9mle2Mtxsu2TQlvlZLZWUPhuMcUIoY0azMvs2K
    Ea6kkh7BF7WWabjbyJwzvUoKtPvkrJ44vcW9XBSUYrdL+N2AsxfBylLD6pBL1h6mBVpelB
    sse077smfC7N2vNE9gtD9rGMmU/b1X06kCrpcsnH7qIg3/wB6L4qNdCXawETUdf9JyMSw6
    SQ2OKHDytPkeIbkzgl/3XlI6DW43DvkhCeZnCcT0n1RMxlemrnYbjtdq4diw
X-ME-Proxy: <xmx:I7sXa3DFk0VG2mqxKt6ht4Xg7GbR9_XkzZBOQaHilO9bfMPuZDqeGA>
    <xmx:JLsXa54wbsc_bfuV3UX00ce8qxpYsI4SAEfqEpqFI41J5Cx7rg731g>
    <xmx:JLsXa3A4_AGT8whdvjZnDdFt8yaAegoqjXT6r5nFYRn_6psBfilG8A>
    <xmx:JLsXa368jSGlHWZAy02NwikSqg9Utgw35-nNi1_eng-U2-VVeTZx7g>
    <xmx:JrsXaxl60SgAw163IcJHyU2EAmMU3GhQTgpmkW_IgyFaUSGj9xWIyQQr>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 95DFD32A0099; Tue,  8 Dec 2026 03:09:05 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AANdbBZs5zA-
Date: Tue, 08 Dec 2026 09:08:35 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "Jerrin Shaji George" <jerrin.shaji-george@broadcom.com>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Catalin Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>
Cc: "Cyprien Laplace" <cyprien.laplace@broadcom.com>,
 "Keerthana K" <keerthana.kalyanasundaram@broadcom.com>,
 "Ajay Kaher" <ajay.kaher@broadcom.com>,
 "Alexey Makhalov" <alexey.makhalov@broadcom.com>,
 "Broadcom internal kernel review list" <bcm-kernel-feedback-list@broadcom.com>,
 "Mark Rutland" <mark.rutland@arm.com>, linux-kernel@vger.kernel.org,
 virtualization@lists.linux.dev, x86@kernel.org,
 linux-arm-kernel@lists.infradead.org
Message-Id: <43522704-a79e-42f4-a77f-f018bdbd8152@app.fastmail.com>
In-Reply-To: <20261208070013.24933-1-jerrin.shaji-george@broadcom.com>
References: <20261208070013.24933-1-jerrin.shaji-george@broadcom.com>
Subject: Re: [PATCH v2 0/2] vmw_balloon: Add arm64 support
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Tue, Dec 8, 2026, at 08:00, Jerrin Shaji George wrote:
> Notes on the design:
>
>  - Detection: VMware's arm64 firmware does not describe a balloon
>    device in ACPI, but it identifies the hypervisor in the ACPI 6.0
>    FADT Hypervisor Vendor Identity field as "VMware", the same way
>    arm64 Hyper-V does. vmware_hypervisor_detected() checks that field,
>    and the driver returns -ENODEV unless it reports a VMware guest.
>    The hypervisor does not implement the SMCCC vendor hypervisor UID
>    call, so arm_smccc_hypervisor_has_uuid() cannot be used. If a future
>    version adds it, vmware_hypervisor_detected() can check it as well,
>    as Hyper-V does.

I think this is currently a show-stopper. As far as I can tell,
the vmware on arm64 is only a technology preview, so I would hope
that they eventually come up with a proper interface for this.

The current host side makes it impossible to detect which interface is
actually present. What I would suggest is to wait for a standard
interface to show up first and make that work, and then we can
add support for the technology preview with a check on the host
version, to make sure the guest does not crash after the hack
has been removed from the host.

>  - The balloon protocol works in 4 KiB pages (each batch entry is a
>    4 KiB-aligned address with status in the low 12 bits), so on arm64
>    the driver depends on ARM64_4K_PAGES.

I still don't understand this part. Why can't the driver just work
on 4k units regardless of the page size if that is what the host
interface requires?

>  - On x86 the driver keeps its existing "inl" sequence, moved into
>    __vmballoon_call() next to the arm64 variant. The x86 behavior is
>    unchanged.

If I understand this right, the x86 host version has a PCIe device with
an IORESOURCE_IO BAR for the register interface. Have you checked if that
device is visible on arm64 as well? The legacy PCIe I/O port handling
is a bit fragile, so maybe there is just a bug in the PCIe hostbridge
driver that fails to map the legacy port range correctly.

If that works, the driver can skip the nonstandard HVC port hack.
If HVC #86 is the only way to access IORESOURCE_IO on this PCIe
host bridge rather than the usual MMIO window, it would need to
be addressed in the hostbridge driver.

     Arnd
