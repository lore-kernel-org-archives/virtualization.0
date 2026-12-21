Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797889554;
	b=D9oGRwdC1ysKfYOFA43SudhAywUFQ3wlBR4BJpoi2VqKE2fyNhMngrbJk1IISd1iLZyd
	 vIeuKBsXLw+zZ+CeD1EK4cnIth4QnJ27s65pzmVgm6HvaYgCKgx0EseQTLWgv5NJeFj+Z
	 +0KUclLN2At37nnZIOV4aNzZwMr7yR1f8/jmy3VfZwh/bjmC+aEb2mPn7R2gZdQS02AEi
	 CsbQx1zXgxCetkcBpWl0tDNfRebrynG7BLyKA40MPeoap70H5YPXolHteFYiN/gob0lCK
	 GqafkdUkL3EGEDegvwCK0ZocQq2RD2EKPO/jgYZh7VO/sF5mVq05/ewPxyvTN3JPKtg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797889554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=yNrn6bwrW3PNt+y4k2xlFPDsEb87ceqBfMDxxQdvWXo=;
	b=cwgzW4mr02cbZwqHRlPCncjTIOJAcqAMuIb+pfAeXoZVZLuFTLVPl6wUYqGlp3m4yAJ4
	 rCv3fth8rtPU6a+DxknESkFuzpe6yYzVQmgwbpX8vdIouCkKOa7jnYXXJe1UhMuBl1/fy
	 TU9a32ENf7a7hqV6vEOJeEKnByb5viv0/f2kOq+ygUoHguztL/mz8BhrLisFV52y7dXb7
	 zqqc0IMWGqtdXqSK/JycV7Ag9pKM+/8sl6xNA+OfD4IqzQTcxanxChI6XxCEKioxfpU32
	 4c1kvh8H6tsX+lR2tcJd3IKq53DOMSQJLfH3w+2Xr3D5QMe6t5AE0jy3ilkkJBH/QPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hmMHfpZS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D491606A333
	for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 21:45:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D491606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hmMHfpZS
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c39bb7c053so65795e87.1
        for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 13:45:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797889552; cv=none;
        d=google.com; s=arc-20260327;
        b=g155HEHlPo21kLmPWeS4aqGD6rBHEMY6AywbH78G6142DFETaciDqbmNRs7I/28crK
         0s4gygcYwSOrPIwLmcD1qOo+wd6t6d+a9qJRLOEC3JnzKB7/8Cl4+0kqRY1Wdw/vCQYD
         InQUGBdV/Da6PaH6sZm6YpJ7Ky8v3Zt0ZL7TS2ghoMri6p4xDGKOOH7KLiE9WQmHoYEn
         8vqbGekEPyoK9ntqoPRkUM/i8KTNO/5zEOfk/wH6KkGBRsN/qA2TgTMoVdj7Dk6kSnsz
         SBedp8cBBqr65wihZcUgbFdCxNEGlu4BS0yzPerCpvPkHfITJ4O6Fs7fhePMFeW1wSf0
         cubg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=yNrn6bwrW3PNt+y4k2xlFPDsEb87ceqBfMDxxQdvWXo=;
        fh=SXiBfUjYsRtazkT69oi0fFXkKH/5T9vOmRYjLo/daas=;
        b=oaDWUKpM9QiS1op9zdrbczuPJeLBdltuDU/198lKNpeOszFvbEeUV0zcTWgi1C1r93
         cW5WLH6DPhYUBTkkZdKCgAe8Q7HaJcvVkC5sD7YmDEwl8F9bdLURhP0+rqW0B/YkiCb5
         Dqdhdh277j/WfMMldaftxvJuHR4IpzZZydiFKgWUKolyA1+YIhPB+ltIiijEKjXEQBSG
         JxusV8tFeAeG5LbfF6kFtn0yjyd+up7TfnswTvTwCxZ4MRifiCL8+ncNLVKr6GTIgmQ0
         0a2wqtFJ7o1/Z/2uGevXNb7pXrvr92z/1zp5cVhRFhCfr+5y9qNk9WM+k50u3j40T0NM
         YkSA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797889552; x=1798494352; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yNrn6bwrW3PNt+y4k2xlFPDsEb87ceqBfMDxxQdvWXo=;
        b=hmMHfpZSnzOhh1GMSETuiLZcO4/yUgPHu/BqlppnlH+UgSsNml4084M5FpdaXwcwq9
         I7KxPtls8Yj8kMSFf0we/oqe47F57GeyaTcVPAHvxrf4KS32e8yR3klQt02DuMsKjgwU
         qmzPN+OY+bBeUmGUqraIe2Ni+OfImowbN6ReQGJyu5OB/X4sZjDUE7L5Ci+i9bOz5SVo
         c/YJoS2EyEXXGmct015EYMvDIJxgI+7tAHcCIhCxAVVgztZXsysDZaeRNmt70ud2abfA
         6hP6APM4ewSei4bcoMb32hOb7O69VKEwOmEr1j+ZrbjRrgGkLFV4if4N5hYdfacPaaih
         fssQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797889552; x=1798494352;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yNrn6bwrW3PNt+y4k2xlFPDsEb87ceqBfMDxxQdvWXo=;
        b=BzPfDlPWmBJXZdOAfp5JUSjjADJAkHQcu//NBNzuxDLuyP1QrUXyJK18J8KU6UuDOR
         MWmoRrbTgMVq8tkhHgD31ti2g+/zpp5quPBXokPdvqWgh6PhAqjhTF3cVtitQlz3XoPC
         QmT5sRTNdvZcPfxbzp6b1BS+1L3RmNwZ8LD5fMqlozPSx+qP8cem+wOvqtv3bW93vyhE
         rluIO2uB88/NJyEnYQozujwPKPh/ZUWOyCRItG8qUQ8WWztaRUxWI3lVGeDfhbevWCg5
         Ocga0887orpmqNtQ0kBL663loTLw4NijG9E+zbv7KYl8fMFbo0yh8+rBSKL1m0dHtVSL
         8tkQ==
X-Forwarded-Encrypted: i=1; AL+hErHm1LxfZrI+cWHcxundGWV3PtJU6VCh0h96v4rD7/5mGYqX5QBuEEEQf+EwjEVmR640AaC4ohwi4ql7kflwzg==@lists.linux.dev
X-Gm-Message-State: AB4q+uH2lhWZbHplJUp983QAXA+gGPx1I2/mc7Gp8p/y0Bpj5g4K3Xql
	xA3kSJpClAuMcw6eIkjLKIds81e6DWsZ5JNFA+M6QnlgV8oN+VUGCulK3f4aJxjqsBdqcbF/9c8
	rHqqCoy68ipC2aX0iHCvWcmimUtfqWH0=
X-Gm-Gg: AZFdTZc0UL8olPnmFQ8r45k6oM+m3UpVet/qJt8FxMe4JyLyhyp2yaRmqWbBYpW7ck3
	rFuOxc9Z9C8x3MHsZ9gDzj1qVQZxDj4IISL59ZgAgpBt+JDddOBzBV+GCFHhQ7j8waeAeLoaX9z
	7+IbStpwDJCpiUjxxN6/bTsmoJUGXXmFo/5vdL/WHn+eqeO5tqP3ZPMmarP+ItaueMtof/dDqw5
	uvn5FXKBsqF+tjmnmuuXXfcuILzvlne3MkdSAuZK6Ee49KElBCVmzYO3xRNk9VIaQ4fbMMNdq3C
	2JkZtBV6pAtQdfu6SNySCRBnVtG0RPvxrkV86IiJwtyxpxz8DjjRr6f1eaCeMMZrhfi1Ws0iMIw
	zoRDxuqgPkLvWB3ftZL8qwAjYT0z5A3DQBpLyOXudiEKotLE9/cfJ5gOd/HVHEe0fYWnQexdy6r
	BDl7j9hq5HV90R9rynraEQLsMuef33xI4Pta4=
X-Received: by 2002:a05:6512:33ca:b0:5c1:5d1b:9142 with SMTP id
 2adb3069b0e04-5c580a0e824mr2067016e87.13.1797889551865; Mon, 21 Dec 2026
 13:45:51 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <CANY+HFcgEaF6dioxZ+77PkKxysj2sNh2bD8pS+R4_2aPA7HmXA@mail.gmail.com>
 <20261221110418-mutt-send-email-mst@kernel.org>
In-Reply-To: <20261221110418-mutt-send-email-mst@kernel.org>
From: James Widner <jameswidner2@gmail.com>
Date: Mon, 21 Dec 2026 16:45:40 -0500
X-Gm-Features: Aa3M54pktDbWrFNxy5pF_jbxt_CwG6imtlEPE1loREsbWIe-9TLQej7QcnzHvdg
Message-ID: <CANY+HFdmfo5to74t3LHSbAaoDJXDp9Jr=WzLJUiiVKVSscajxA@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] virtio: validate admin results and clear migration buffers
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>, =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Yishai Hadas <yishaih@nvidia.com>, Alex Williamson <alex@shazbot.org>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Shameer Kolothum <skolothumtho@nvidia.com>, Kevin Tian <kevin.tian@intel.com>, 
	virtualization@lists.linux.dev, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Please drop this series. I went back over the test. The data return
depended on a modified device reporting bytes it had not written and
on forced page reuse. I have not reproduced it with an unmodified
device.
