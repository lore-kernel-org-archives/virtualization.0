Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797187236;
	b=q4IDAPmfsVohf6c+Nh6GRyq/zo+lR8Tx6Q6Y5hzSYFkjl9jpNZ2pjCO5dxo0oB9l2uML
	 7z2kvDBr95t+RRJ8Zs+UZ1kHe5qmncIzNSEFaoWyaGDXMczXb8WqkL/405rBa6Tx3tYhG
	 Y8y0gIlGPZTs3X757i0GE1xL/jLQIIwCFwI7QzQ0fepAkeN56eKzaI944MP2b8yL2TcPB
	 s49xGW7M4yM4FWpGJyRhZOycqNWT3fw8HM08nE2fVZKNMcc7t6p/lgzq47RIsqZHaq7++
	 eH+53IHVrp4saRk+hlSUjCxnu+iz2/Nz3bX2OB17dE0DbvoBbm3/R1IUDxV1KRGom6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797187236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=95/wLwDwDbS3ziNqE9jLrryscQI3fY/6kaD6YjXdrDg=;
	b=TZ/1JKwO9w4HEQQQR2TWjH5fPSnHhnG01rZhBsoc+XDzWzSeiMA2kpPClfzDyvAdCQ8H
	 4casDP9j9bniEXt2ztnyGjnNuKsEJ1rs3fW1x7SAd2DYtTsTjx0/pPuvxM93I1+bNeKFK
	 X/EyD16PGE1DO1w9axZa0CgaSpgFAsmbttwfqRCXBgCv14SfuGzIOpsgZb63u6O7Q4pet
	 PZPB9wnF5bmsKlcEeLgeMein2LT4HPcS/NoAL0DW+1lfBPDSoQmMauCkCxXxYobjIdFO0
	 6UWD2ExJyOIByDNu3EKwJ4ZEWSsSMQTb27hUDZf5wx4s4OwZysBDVRsA/shPAlWDBKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="qc/Y5epw";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6334E606A31D
	for <virtualization@lists.linux.dev>; Sun, 13 Dec 2026 18:40:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6334E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qc/Y5epw
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-389abda70cbso3398425eec.0
        for <virtualization@lists.linux.dev>; Sun, 13 Dec 2026 10:40:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797187235; cv=none;
        d=google.com; s=arc-20260327;
        b=HYcpgbRw0k3hUSPJY+fympSs+/2+aUAy0nAQ+ihlsNEs1OT8owzTLdKnKWgHWAItf1
         5U7QDddrjT2chmD3ILjSzgmfgE4zF87VS9nXNLTkWUK1RtTeuTpTnLzJ9CehPN3uNaHa
         mDsXiiP9BsY6fnnVZgBDlg/+74eroK2u1uBh6lM9eXVVHJPHUmmzdh4IWZjj0jvFuk7H
         OHIKxt1xLv44cDNjiQMT7Oxl14GZ4cAYIaJntofFe5kz2XY58us+PiyiDQAONs6/2Rnf
         aHzwsKTywaS/1adDaz0iiE9X//lJHkK3pPxf4G5kIBt79PeNk7w5l/FWJhhOin8XfFzT
         tmCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=95/wLwDwDbS3ziNqE9jLrryscQI3fY/6kaD6YjXdrDg=;
        fh=Gm9wmu1k8YqrdUHmcyzqJMq+MJRbGwMyGWRI+6dhf48=;
        b=DtixslDSStDXnnNuSBVcy9OFgomVmQZ5SRsD0McagkyKjI68aYro72zK6aAot0Gv4a
         OrSmL7XoP5tjPzCWQoYmwGT7q/w9pXSr+gnWkqvjnJRLx+5E+8CH9E8kH03DVWSx+7VA
         7Oa8NQR7eKeGfCcmNTGq2X+XNu3kRwextfflmEqCx98FoCl1yFAtaemX6HaFILQ/e3oj
         G29EX0LwWyHV2kFvBu0bYMcqt7XsAhYh1aX9UmozsKALlycjQ+oSMcwMzuHxLbgUZEsq
         mGabEX1WcSH2YQfkDPnr73NtsjgKwumcNtO66lbKN/ziaKqRy7ydkYsNDzxiNy7qeFRr
         spjA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797187235; x=1797792035; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=95/wLwDwDbS3ziNqE9jLrryscQI3fY/6kaD6YjXdrDg=;
        b=qc/Y5epwiYxMhEY74of2KJnISjgmAmAFgYoscx1SyCdG0zYfSYKsoVIvfiJEgoVFPF
         xh/560CtlC3OuR4Z+JpaIzusYVJElu72IRSp08Ushy3PREo1lnfUszJOn8ubjiolrpcA
         GP8iCFzg978Cx2r0fHTok7U8fBAkZL4wYm+lnRxYlrp/K5yQrL2rXn+sL2m8JJHqJLAM
         kuSm4Lg+vOsmDDn1FIPCiZ2m8yRBIUaAn6FNDhifMVg8VgElg5Q8OSrmpvn0i2p4kAaV
         Hm6GoldL4j7Xu0z8obUxWki67Q6YhnDqH/b5k6bbPKXiWz6w88CgSDRKuFsVzw7l9z/m
         3yzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797187235; x=1797792035;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=95/wLwDwDbS3ziNqE9jLrryscQI3fY/6kaD6YjXdrDg=;
        b=XaIKhTx2LVLlyiOSdE9dGyndb1HYtpbW6Citcu1TUQTLsLiSdlUqEBKSk3QAUAGoZm
         /M6fwu6dc4+Kf6cucAi1LnqiHGQ6iRUfwyl3pJoeLxj+3XA+WHodD7t+T4XezxI+2yua
         IyYQ95Tx2Biqj+y5FEECEm3QhwRvKkTIg7mC1kEedlxtzPNKxlixcmeLuCLNgwkorj9w
         hiByZtGrYdw84lUzBTk7Hux3EdJACMxDHLXg8X5iQfOMl78RQlZxl+cXuCS45WGAe2mt
         l4a9gPjGXaqLI/ofgMJg9QfOOgFp+D2n70UjW/kbRh6OX5VoGekGVd8fHK3ygGDuviAT
         9HPw==
X-Gm-Message-State: AB4q+uEaZWWZtIxZkMmedXiw0Ix3OFFLpmsPl6IMf7UgbPDed+O4C28K
	iF7yENA27CkkPzaxobwg54wmRdIQDv8CQqv6+ruCg1AAuC1KI+go4YPJTZRUFKCMrPgRrs8iRPb
	YHi/EMmtedcpyKwkvm6b8zRVsArnL63M=
X-Gm-Gg: AZFdTZc9JtKywaMVC33CHqCtiHMtM+E1J5RUvymnwkzdR0I1ao4zivF9SZ2G5kE1T3A
	jFHekWl9c5exmLggDUO7SfomD7pgZfE118B/uS+955ZkRyR7XJ356mKb5mskho0Z3hcsbEDQ1up
	BsxeuIHUdCI0plDhEp/QVdXFXxugj6khILXospwEhJMK0a+N0BOiluRN4G2fzze/14p8P8sObMV
	ODhSwd6/LtuM9Z6WYDph64nk6shtgdHCTFsPM6KJMCdh+ywLt6hK2HH6MA0n5tlEyw8Pw8mR44t
	mBqa70LIXDJyyPemPcM7FNjY+2W8Kp9cDDmWJFEQy8bB25iIa4UvuAA00/DKRReE9R1FeypfFOX
	6N3G67T3sxqnVdCni3BsgK7+NPNn+Zln2lTcYNseF1so+woKOtqudJFf/+Q==
X-Received: by 2002:a05:7300:e82a:b0:387:312c:1d5f with SMTP id
 5a478bee46e88-389f63d12bfmr6330409eec.21.1797187235259; Sun, 13 Dec 2026
 10:40:35 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261213063823.1524567-2-oss.patchbox@gmail.com> <sashiko-outbox-266370@kernel.org>
In-Reply-To: <sashiko-outbox-266370@kernel.org>
From: Yuho Choi <oss.patchbox@gmail.com>
Date: Sun, 13 Dec 2026 13:40:23 -0500
X-Gm-Features: Aa3M54rkMvwTg50-V7KIJ4aL9tSHvzupyK7gkLp4w_HeSykNAlXw98VMm7__Yhk
Message-ID: <CAGG=RgAJq9axemcLmF0vLmD++OnUoeY3_EBqPMpsHpuKUKGu9g@mail.gmail.com>
Subject: Re: [PATCH] iommu/virtio: Set vdev->priv before filling the event queue
To: sashiko-reviews@lists.linux.dev
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>, 
	Eugenio Perez <eperezma@redhat.com>
Content-Type: text/plain; charset="UTF-8"

On Sun, 13 Dec 2026 at 01:52, <sashiko-bot@kernel.org> wrote:
> [Severity: Low]
> Should the Fixes tag cite 169a126c6e88 ("iommu/virtio: Add event queue")
> instead of edcd69ab9a32 ("iommu: Add virtio-iommu driver")?

Sashiko's review seems to be right. I'll apply this to v2.
