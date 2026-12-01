Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796150064;
	b=OZH4zQGGsZf/M+2sMI71c0tS26lEXAy2YFNTrLt2RtunkuTh1wLlJThmu2I1OGvoluGr
	 QIRBPSw5LPrkV77WOVAn/I59OwkwTGitT2W1BjE3AnbM1+FGgC/EMjhZzRE4TbiaDRxiy
	 qxni0Y9GtDD4kvfb15XamhSri0Y+5ttdFkCRps2lUyXFz/sXU87EX5Ar3LmCM49U0Mrgg
	 hVNQJfksg0JocuhmSHK0jlrQpGfYiiEGMaDCfwjwi5xJ6BMZ//WE4ig3aCc0JiMsxZFVT
	 0R7CWh5WEOE9FJcAXooLk5n5g8JhzcGSDyRRaDwx7kV24M7unZ3mQciUYUvHkiLx6zQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7/qWYtHxYcIkKz0uVZ/ZK7bXO9ofvyVQ3OGNa4Sq4Yk=;
	b=fha+BkUaDb/OjdvuQDZodEphGzogQLTV4v87IaProrP3Ku2SCvDWHyZf8Ft9j/qi1e7W
	 T5X8lWBF4+Lp/bgJ/a4QweAH9rywNknpl0m6bQe1+ZyiUngFdRSB6eWaOz2vGH8iYgpwd
	 HtLOuHPUOOMg3IaOyZUBeSCgmGoeviPDI6A3K5SUnGbfd+tUWz9vrWjAPJmd+CAw9HbrH
	 PQ+T0Eei9+RXAVRs7Bkxg7Xchh0PsrV6RkBf28ULAN1r6my47yJQCXhhPv1qbn0S3pBcr
	 sYY13dSb1+Q9/K6QLNDflAmBQM/Yp9qPtXKdAGdDx+0l6tqBxvPkrOAl64y7IAsnfuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hSX8k5pI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A146606A320
	for <virtualization@lists.linux.dev>; Tue,  1 Dec 2026 18:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A146606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hSX8k5pI
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55c7445cf85so2841cf.1
        for <virtualization@lists.linux.dev>; Tue, 01 Dec 2026 10:34:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796150063; cv=none;
        d=google.com; s=arc-20260327;
        b=E8Q6RA1Maql1vQDxicgGDDdQmb1zYRWuQLQbNBZaYYHPGyhIFiJHPJq8no3wOqUAeT
         TUqrv9Z/1r5/9HmSQRmahM26cg+fThrKygOCwMYSDlfzzurRVkjGgy/7r+Fdtd4kBJQi
         rXTzO3HfRWC2fOriMyFUoZlVoTtdJzF3htoY9LZBSn123aPE7PfHNwRWuvJi5iTFwfu4
         iGTkUct8ZzS32XyeReUiG/3YBpzHsMQtitHg+jkE4jZTiaVsveU9pvLPd5uo56flSXk9
         fM2KHHyRxho+y10N+riVHxPeJ3gjgHFHQf91bNIjjRSEAwXbuI+5YtCzzV2zFXkMMIDs
         Ky8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7/qWYtHxYcIkKz0uVZ/ZK7bXO9ofvyVQ3OGNa4Sq4Yk=;
        fh=Fq+7qU2e3K2llzuwOvbeSfdoVyp5awcGMJGi2oaDPO0=;
        b=GzTFmEcr+o6xlwCOR8x2oq6CTEWYirD4W3Hf46CroyF8lDhWGGxPF40SL0b1MMvpVp
         1S+q5inQpJyDjCvKR/gDgYHpOeT0anfwbj2uknCkDxtfRXb7b48THG+y2pPy9W9DKQJU
         5zwgjlAU7GimB/E78cgVyIdOYk/BSrQhb39WpIT4BMzXncSEg7i/uIO+chbP9u1thqlE
         OHjtAHxSV8QLP7KlOBQchlpN7CTka6ZeTHaYqyIvtjRXKSCIUw6iIiWv9lTiiqhlwVqB
         nTdTDJbRS3a1HS4TST0yRdtyeWou65Pwzl1MZ4nlvMFjp9sqci5WRZeUG/ay9oySroAG
         G3FA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796150063; x=1796754863; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7/qWYtHxYcIkKz0uVZ/ZK7bXO9ofvyVQ3OGNa4Sq4Yk=;
        b=hSX8k5pIA8RtkT21HMQiq7sW2+vOD+au5T5Fu5aLTs2hIbKwKWGIvWU63yWtsEA2G7
         HfQcyrHedjlU7EU/g/7Lla5HfgoiHm+4NabarxjYvQvlReGTTv+mPdRLY43Wz1yzsByJ
         lzcB9Nl/7SCzC24kmq+Cy0H5j9097GZ8sw5S6ZmbCcRX0ld4G7eB3TUpGA6cwFRAZFN9
         lxLw0J2xsydQrtauECE2bgOx7XzaPnk46z0nWc9t2tB2ZJH7jm3aIptNzUH10CiZTuYF
         KOC2mWeTUriz4Cf5ajXoNQHcW6LV4xssEfzi0gco/pji9bGtk4TncSbgAOXl0Oa7/qhn
         ArKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796150063; x=1796754863;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7/qWYtHxYcIkKz0uVZ/ZK7bXO9ofvyVQ3OGNa4Sq4Yk=;
        b=lZRISdoeR7bN/+XjmHohdqhTEI7eHPMDfuI/v3ldOSgp9kAg13T9vv4WjIgeB4f0g+
         ZrAULGolQcSp/eRAoHI7AC3kyt+unEZdXjso6DpO3IdG8kjNNPKK2OqSuu6RlZXB77Jf
         dtBgx9JJTee9tiz+pySIxtTgT3kIpY/2nXES8pR7oKtdVvkQRvWCz7bXzj/BWoBh7yC1
         uID7MRQjIJHr8f0AdDQf9BsL3dqY+lJ/zS3Sfo/vr3Y2Xtn1DXEXr7ttLAPe6KTkCUMO
         UmlLbSe/pAQmTdnrFVHUqBryAVhzdSQto8GBFHGcVKpwfrNR0h139sam5DMDjw/krh+1
         uAag==
X-Forwarded-Encrypted: i=1; AL+hErGObLaf2CXlI365//xBONvL5pAkLcxSXNvUxUTosFOtbba7dpwwJr1fCT+Tg5yIVfclGefPcKE2lze6e0iNNA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8p5wbpjobdDcFQg/PYj+5Elk16nLKOj7sRXcDTj7Nrlq9lfH+F
	tH2iP8T8Xr/KLJUO7Nl8XjbfMIUnckfa3eEzhKD8n/dS+kvdsQI+p2NHBndDJJ00sDOwt5SO8h7
	Jz57cESaVyusjgNj+i8REFkimf8gJMhbQ+1i+ng7o
X-Gm-Gg: AZFdTZf/EMqgM72VeThTLAzLmdTJomkazo078Pvt8NzigreYeXT6fhrU8Xfy8x/Oesh
	okPSdFdEz1bKCp5moxM5jtUD6yudrqQGSzSetFnpteIbxdWgilAtYupkWkKxwDKBXZD3k+Ikd6h
	IQC332JKfx+wiZhjbRYzK9SWv/MozZpB+aV6ud7fgMNHxTMN/tgFrucT5oKGezU63mXcunN6Tbf
	cExpvp0iQbY0xTVFQsEUWG4NRy93MRO1woMT45un7n+of9FrGjRihPCV37jXCDW3SU5ZJhWsrtm
	6s0CpeWpEhZCuAmlCA2FQbQ4VqCmBrnzx7a3UQql/u96Xe2Thkb8dqRTa7VaGb/FYDM6K9Xtbuz
	Ir2iXdjjP7nkARKfqAivhaevq+Y9Mb2uIMNgszv7NfKG7IDuOgTSXc6orlfYKp/1SVrG4Izgj7k
	+3Xk7wX3NyjBPGvG909eQOOOdE/A==
X-Received: by 2002:a05:622a:2303:b0:535:84ef:2e26 with SMTP id
 d75a77b69052e-55d88ff9f2emr104377501cf.7.1796150062069; Tue, 01 Dec 2026
 10:34:22 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130012354.1894611-1-souravpanda@google.com>
 <20261130012354.1894611-6-souravpanda@google.com> <sashiko-outbox-242330@kernel.org>
In-Reply-To: <sashiko-outbox-242330@kernel.org>
From: Sourav Panda <souravpanda@google.com>
Date: Tue, 1 Dec 2026 10:34:10 -0800
X-Gm-Features: Aa3M54qO2AtIw6rEKcvMoNp24_6HcLpRR_li3LNeB9vV3iDi8fiq7D62MFs8naY
Message-ID: <CANruzcQyDhNbeKoWigY9yTJWFzDJhSHmwbb_hffQu-Azhw3Dhg@mail.gmail.com>
Subject: Re: [RFC PATCH 5/5] selftests/dax: add devdax_discard tests
To: sashiko-reviews@lists.linux.dev
Cc: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org, iweiny@kernel.org, jack@suse.cz, 
	xuanzhuo@linux.alibaba.com, shuah@kernel.org, david@kernel.org, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 5:24=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] selftests/dax: daxdev() defaults to /dev/dax0.0 without
>   operator opt-in
> --
>
> commit 1e1297c97ec7f971120dea46ce76c41dea821f58
> Author: Sourav Panda <souravpanda@google.com>
>
> selftests/dax: add devdax_discard tests
>
> This commit adds a kselftest for fallocate() hole punching and
> madvise(MADV_REMOVE) discard on device-dax instances.
>
> > diff --git a/tools/testing/selftests/dax/devdax_discard.c b/tools/testi=
ng/selftests/dax/devdax_discard.c
> > new file mode 100644
> > index 0000000000000..4fae31b186d8d
> > --- /dev/null
> > +++ b/tools/testing/selftests/dax/devdax_discard.c
> > @@ -0,0 +1,250 @@
>
> [ ... ]
>
> > +#define DEFAULT_DAXDEV       "/dev/dax0.0"
> > +#define DISCARD              (FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SI=
ZE)
> > +
> > +static const char *daxdev(void)
> > +{
> > +     const char *p =3D getenv("DAXDEV");
> > +
> > +     return p && *p ? p : DEFAULT_DAXDEV;
> > +}
>
> [Severity: Medium]
> Should daxdev() skip when DAXDEV is unset instead of defaulting to
> /dev/dax0.0?
>
> Because devdax_discard is registered in TEST_GEN_PROGS, a default kselfte=
st
> run executes it automatically, and discard_reads_zero and
> close_preserves_data overwrite and punch holes at offset 0 of /dev/dax0.0
> without saving or restoring existing persistent memory contents.  The sib=
ling
> test tools/testing/selftests/dax/dax-kmem-hotplug.sh skips unless the ope=
rator
> explicitly opts in via DAX_KMEM_TEST_DEV for this reason.
>

v1 will have this fixed

> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130012354.18=
94611-1-souravpanda@google.com?part=3D5
