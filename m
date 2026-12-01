Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796115843;
	b=wbm0qFMkIUDxU6RrNs9ltnxRxJR2wk7OTEeNjdhLV/Ex96ZGGbbc/CUQ71KDrOjIoAhy
	 xRRzYdcuq45topAqzopTWSCo9ChVkMXutyTxgQ2X7NXgOUkVeFTpOoy/oFL68r9Re9dFZ
	 rrCwSjQQMttOI5KZ/SFulerMWyNTY0kKF88zpnuITAsseQ5mMkJS2UpJPPEywH4ex2aDB
	 ujTUH+91+kmzbhu2kjjWKXOmLeSZDBvz20md6VCgptSHrbVEnXngKXjbmlhoucEyi3MgJ
	 DJzpd0CmuJZy/ITKosDm/H+aJ944XZArc+KU09hj2oEx60sWdzKvCNfkn4TLS5+VEyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=cNvH5w+zTiAeDzco4C8hwCeFMBddDy8DHCsVV5nzHPc=;
	b=tugYEmQtEZt665AF5GOwgXIfUjVcyUaGBOgJf7cY/nY3onnYFRR5v++q99vkzNnRx+OA
	 Rf02CrRsG+inziUfj0sa6jfSygwJv2FoZPqofo4MYaRrCYp9hKVS7FHoNDGZVQBGtjcVI
	 9ZQ+bYf081/Z6dd4VgBid2k0DMy0bq+yNvoTXDSyLTZEuf9zICBXlq8X5A34U/hpGEMdo
	 EVPlsY63qpPkT3ENzNojeaD1BJB6pB73SkibzaoYju6lp66f7Lt33V7zrp1sDIp6sexSn
	 uh+FYkyvPEHhXPhVpw0cU+oME1HCE2TMYGGfLLdTMQCdluLW/FHqlDCe4x5hzR6tUbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szeredi.hu;
	spf=pass smtp.mailfrom=szeredi.hu;
	dkim=pass header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=OC3eCBoJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B9C3606A32D
	for <virtualization@lists.linux.dev>; Tue,  1 Dec 2026 09:04:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B9C3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=OC3eCBoJ
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-9496473b511so1364370585a.0
        for <virtualization@lists.linux.dev>; Tue, 01 Dec 2026 01:04:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796115841; cv=none;
        d=google.com; s=arc-20260327;
        b=iGmtOPiAKZk2EhMpSkc2jLNt+zBdA30hu5uGz7CrfikL/lfwgFxviweJCiGNGoyibf
         nCYe94myvAScIVjBeVgBOkW6ZVm1nEWZCPzirJ0gfNIp4FPQG56FoyH61KfevqFwDMnW
         t+K9mWB0ig1sDG0QWmzAYh94RSAWAUNnKeJpc/tmhkFSp0wIFqem1wTT3uhPqKVHeoqW
         cwzA3/ceIwQubQ3XtjrgxrflulZMbl/KtQ4vqIy+MNIHFOIBKX9ZyGl3SuTIUx8v2PU+
         wISLEe3iC2lcZxuXcCyK91EOqV4p8XaBp39WQHrt0aeHmKjo9relWZ59rUPWW62q6Xku
         hIZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=cNvH5w+zTiAeDzco4C8hwCeFMBddDy8DHCsVV5nzHPc=;
        fh=abAeeEqphI+MHBDCbOdqFrRXQLZewajREj5OINK1MBQ=;
        b=giMJSqiceMGcHUw9/z5sMPB8p+DGTfW3j0d4RxnzWfxgMRqSebsG/2Y5h/WS5lUFC7
         rhp4WaYxD2Zb1eUsMZK2scsnyloIyi73fi3LIdJ0iutdRsaEm2ixsGM8MxY9y3vGvOy2
         G2lgB9Zy25f6wZHMvD+VsHYJ6l57Ao0vjXpOStWyztkUOBHSc5R9wdLb3f3QDih/+luy
         GYX48k9xVbs4B6qsyOXHeSL4MNWl+NXrzztvqmur+o9HRBkYWI8PxzL+E5rV2GbQZyAn
         sJnG5XsWwp+Abnh7y/6Ewued0//twHMLw4wfwDfLaXU2Bdx9rROLvHRJ1dd4PMJ3v7pV
         NdWw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=szeredi.hu; s=google; t=1796115841; x=1796720641; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cNvH5w+zTiAeDzco4C8hwCeFMBddDy8DHCsVV5nzHPc=;
        b=OC3eCBoJuGySFRdc59pKIuGs9y4N8XhsGFzIUXZ63HkZMK/SHBGPYZwbcz/7rJ5N3W
         lUXoR1ZdI77lzhTxZclR1k+JjuMlbKTC01UVHVLkQHqy2L1zaiOSvaJi7gANCZxaYHz9
         NKguaAy93haxhgK6kgHRiVPh7AaIHcy37zEUs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796115841; x=1796720641;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cNvH5w+zTiAeDzco4C8hwCeFMBddDy8DHCsVV5nzHPc=;
        b=NRBf9d99fUGe7DGJM221MChxfWLSC5Y1uL8LaTnV5LGCX+SCCxxJOG5SQM686bfRQ3
         45Z6t+05ZH5HOTvzaL/ry1EDOEXsKFAYEpTTOERX/X+nM1EdOkfy5ti4FbtwLcdu6+Ja
         0JZ++Ome4PqJiMb6jkTc3VWFf42Vf2vh13IAPriUsBSuWoK7LVJNdUUGtDmuVNUinoWd
         Rcts3j25O5GCwGPvPHV+FS0osbRE4NE4U9KnX7itOkFIpe6Tyc8R8wRQlMFqkcHL9ICI
         vBYy6JZImQdAS4BO6lAKKlvlcVZZO+C1CBN0lCrn72Idw+ijGf5yj1RoAuRVYgKFNJHY
         ZLoA==
X-Forwarded-Encrypted: i=1; AL+hErEnCoiIXu8caClBr9r4kY0mW6+NXnJeGzVLNoRlzIEWBnCUboqQLoZ9cSCu6l3zL0ieRW19sbzQtFzGSeIIzg==@lists.linux.dev
X-Gm-Message-State: APuU4Z+51gX/4u/8BI+S6P8RodSFejrecyZ+5Bcq8B4BxlVJ6+FSLrMK
	e/NJZRnam/TagCxGtpOMswkNQI1Ix1QOrcbpHCvnAMTGiIwyqMRMU74AUW4mZmA77axmgCUQ/hf
	K8AdApbih2FR4RTlwJf1k1oZk55o2GkEn2YnLPhfrag==
X-Gm-Gg: AZFdTZdrCxTy9PeBKg3gcMV9SiNRswPudLPXbNz6WHa+X4T9RWQFqpMU9mbuopQku5e
	/6ciXN9foyp21Hgaia1RKlMM2QrYf8GkgHcFvFwfKA2pUbACnk2loVsbAUzOi9ju6btLW4TicMu
	J1lBQS8lKRX7XoLa8Mld46KR/C0HUVr2n03PcdBGJaoqzU7zcgay2XuQumLn67SEDKeS20Mhci/
	B0ER3IRvaAsA3Mg5cTSm6PJhFflN47A0gNQshGExKkcoigVP9RZEgwGP1YHlBHmOLyPXR6kGos3
	/3VmxhIDhpWi5g3dl8A75HIoUalpO6qwBl3C+muNHOk0PxFa9zjdPbvxlTMYkVALK2/KT4I+eIi
	V/SEnDbbwmU7uPlW0advJo0VHEAUdqveUUVSEShZhTs6jnpXh3OxoK+Wjn5FIdvcqjRFoLQ==
X-Received: by 2002:a05:620a:2585:b0:949:7058:dbcb with SMTP id
 af79cd13be357-949b35723b2mr6701275785a.14.1796115841057; Tue, 01 Dec 2026
 01:04:01 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130143728.326871-1-mszeredi@redhat.com> <20261130143728.326871-2-mszeredi@redhat.com>
 <19f7d367-4ca8-4c4d-a36d-0e365059ba39@kylinos.cn>
In-Reply-To: <19f7d367-4ca8-4c4d-a36d-0e365059ba39@kylinos.cn>
From: Miklos Szeredi <miklos@szeredi.hu>
Date: Tue, 1 Dec 2026 10:03:49 +0100
X-Gm-Features: Aa3M54qnq-1J-XSvFlo85kAd2aPNCzPo6wArZmEfDWyikovswE0sJujbVr4f2vA
Message-ID: <CAJfpegtRBD4wejoUbF_6xeV6dK5ENoYg=xDV8xDbiYnf3hprtg@mail.gmail.com>
Subject: Re: [PATCH v2 2/4] virtiofs: don't abort DAX removemapping on
 allocation failure
To: Li Wang <liwang@kylinos.cn>
Cc: Miklos Szeredi <mszeredi@redhat.com>, fuse-devel@lists.linux.dev, 
	virtualization@lists.linux.dev, German Maglione <gmaglione@redhat.com>, 
	Stefan Hajnoczi <stefanha@redhat.com>
Content-Type: text/plain; charset="UTF-8"

On Tue, 1 Dec 2026 at 09:11, Li Wang <liwang@kylinos.cn> wrote:

> With the current virtiofs implementation, these ranges are reusable even before
> the server has dropped the mappings, and failing here wouldn't permanently
> take them out of use. Perhaps we could update this comment to reflect the
> current behavior.

 Fixed up comment.  Thanks for the review.

Miklos
