Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797272308;
	b=acBjbNOJ89ebUTV5+M8MeUgIY5xR/+Tv9DVVQy9yfjkeXALsjKSreGNqskMgH5AOSsHq
	 ppF/xg8vyge2zlFG409Eewg3kcWvN19ZAghw02Uo9Tby0vDyQfOZSMGAcZPTPK9t9VGZl
	 eWD3UvyZmC7PBAtoqWJAkUiPeyi0kwKqkmTN4mvVhZApBWbMK+grnXD/JLBBNqUYODv6K
	 PBBhJVAsK3bNQpbPN5rIZakDARk2bgtHQI4TlGHGwPNfof8gDuk+F4/4H4nkSxvv30jzw
	 AZBgUrg2Zykph8issYClJ1vs5uZSxe2BJDcdgdEicXeW86rrEyot6mRTJqMFjdDKdCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NRTQZSdQMiLv84qB85COD0/p6qwBWlwCSL+Lb4Ke2X0=;
	b=Vhr2dE7QHK1jz1xeqtvb2EZw17zrm/Fq1ZO7r3P428NmndkBCgr+Rv66rj9MabX2R/3l
	 w7T5HtJYxM4NHzY207wl75AEoAILUU3FqxzjSt8d7wItSjQicACa7pYW4iUofvo5VyFrM
	 2NsxeX3zaV0477hcNzrj4OK0jrIIGRggB/Z6kYoB3/fPJqrJexIWVuLr+M1fI+oPehXoD
	 vjIfu/Nqy0zObK9s0QtwDug7KVLGj5yLuNYOIEbB9hWia+VUlceTk8vf2KvFHXF+NsvgV
	 e9mqDITy954/40zoLr5iUf2ABOD6H+O0nu+ik8r2b2SbtQpc73uw1BZ+dDEmUs2vgoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=a+83gan0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E05D5606A326
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 18:18:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E05D5606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=a+83gan0
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-54492d8a988so58181cf.0
        for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 10:18:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797272307; cv=none;
        d=google.com; s=arc-20260327;
        b=lW/mLRY6EUCVe3DPR6OcDht0Jo3ok/6wsLUzBm6KkQC+BHh03da5K6y7Bs3DpzTqO+
         pDfKC1K+o8t24rNnLx2YGqckY8jtQnpZVcS3f/1HcyTSCtYinNYWufueLbuWmC10wdO9
         HSCCglv1RCz8wITXULNkKGFkZb8Fs3yYrjJ/P7od/832LsKpkyZoKs0HTRfvTwiCa1Hp
         nAzSi4a1F7fSLStsma5iOz4hrsYSZgFe/3uvw0zGBihDCr4dsGElsp8pd4LiavFnGOlV
         j69rLU2lEk8e+aw/MHRA2s6zM16GrR7ZIo0pS7knn0omB7WIj6g4wp4I9siGwzs0qdEw
         drOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NRTQZSdQMiLv84qB85COD0/p6qwBWlwCSL+Lb4Ke2X0=;
        fh=SUKqzt+ypP+ZMffFQl1AoN7zE21qbKtsst/MkHi7Az8=;
        b=LNIytuaWuGpJImwItBjB5LWfhweTR+Rgn2xsrxYkqblIHkIu+hj/IxwVbiA7r6vv+Z
         Um++OTh1mKIDOTop09zIw6EoZAwhDpFc36HeDk6WP4AwCj1Yy2bETbu7Qd80PYRU1SS6
         a/Y9ixXO8MUA0Q8raDKubpRIVpdKu6tpn2Mzfk3TxHiT0zGitD+lEHFkOa2k5fhjLd1s
         e0yWdM1fZdFTm3yZvzc3HdyCbMuBdJkzgl48svsKx1MrGteZi6h3eLDiMYG3tPlEST0z
         tt9GLsSG0Le8uHoZVnwWaX3pZdVUDtK38BuVJlCoGTTyQ/SSlZmHHqiEwqZS9ljBSZeL
         hTyw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272307; x=1797877107; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NRTQZSdQMiLv84qB85COD0/p6qwBWlwCSL+Lb4Ke2X0=;
        b=a+83gan0xioeQZrRUnAhUmZjj1qY9Bjx3sn4gBp9ARN6kvWcqDc1AjKq/Itfm4khEz
         k8/v6V+NNHX9D/irWnr3j0ZFRmcIUeNwdmBF80zbX100SfpT0VqpQFHW9agvkIDpF17V
         ep1KHyNlybDRVXAdAEhV4PeMc0vweN/cIs0LHE4rIfExoLqJo9HWOM59Z+v56Qza6p3n
         RNbX6d/4jT2F4/yeTaOFsA+Fy2iDPKARnPUIhGdSYQEIYlvJ2tGStnWpAVitR3RuWRj4
         v/h+ceLjlhHwX5Qqp7+UlBUAIkWjbnsHqb9vS3kWhXpBvAYTpWJB9c08A3nm5UT7fYtL
         Rfjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272307; x=1797877107;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NRTQZSdQMiLv84qB85COD0/p6qwBWlwCSL+Lb4Ke2X0=;
        b=0HLS5YDGSwifnYLBFGFxvfU8H55/HkurwRlZEeMRnVbaINuHM9bTs+7hX8DdqSZ65M
         S+0ng76RO5LbFxT7WhUgPhCgXnO1jNh0pM3/InY4ZtADHjSTqptPw2DOCizo5VeMLcU0
         wa94TF62Xu/lu0pg3iHAmV4ORXleS5tkjql/dgH37njEIclCjX/vm2jEGhzb+5DRsNkB
         IxEt6boAvEc9Mo7e9c0X/fEJwNHBc1DsnjHak60PV3aKyIp78Zs/kJzSEt/zWrRwMAFu
         Wet5fgJumDdt/xI6z7bBwhm+oAEnlCeay9TsIaQWlhi8AbDFM5q90j5tKTDV5Y8g9pdF
         gGcA==
X-Forwarded-Encrypted: i=1; AL+hErHCEbbRzikMR9HfenfAqGjSzx1kkc+bZNHKjCjKmy8zBlZyEsupnzAUC/Kt71wVjqYe6a569tctZoZM+wEOaA==@lists.linux.dev
X-Gm-Message-State: APuU4Z9ib8UFKzrngyqVT8Bub6O93WaANwdSzm8gEuYxg758muDvTVl8
	jUqFavJL/BHdjwh1CmI4Cp2vOoeJGA4dG63VlRQH5/5lr9GXEtmbnvdjzF2ULFhPgzCSIDsU6/L
	liLj1zwT8NXOJ1VfYI9k4hP2xnh+PkutwjT5B4PQv
X-Gm-Gg: AZFdTZedDXPsRoMSgt3IMwnuWN1MA0T0WOxBjUksLYnHcC9AiK783DR7lV5TQyrSZm8
	oCAvCcLJCAdW64FskgbKjP5QTnPWs6qkUPMeO4UpInySW4PzB06MkPJN/vOJThTtYRQfyz0vOzE
	CDhu9QSMKqPnk8S4YmbmfpE+yA+b0wYDRD25i39H896ZnXu902AHOM3zgwNJCHXDoGusK9Ujg2L
	c2t70hX8xZdrD/yQ0PW9/lT2jcc2HS2JlGCW5+K7Ah27lKh653KLmIVNnlLAzM6oIeOimLgZf4W
	P2h7R7LKW64Ty1z24SYv+3D+6IEWJoCh3WZj3xJe7Up3HfiUT4nSfsn6NJi/isJexqhxQs03zaq
	DgUWz6fO2X8krYpPiOX3L25apWS8C5TmVupAvjjzc50PiVCTwA38DRMKMGouxR8kwepGgxlRpPw
	Ilmx7Bl0OKQTwenXECcIjn5YzAa/REnN79wSJSixdnov36now=
X-Received: by 2002:a05:622a:2516:b0:534:313:9b4e with SMTP id
 d75a77b69052e-5602f37f410mr121191cf.5.1797272306312; Mon, 14 Dec 2026
 10:18:26 -0800 (PST)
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
 <20261130012354.1894611-4-souravpanda@google.com> <n46owf63uad6fg6bk5c7c4vgshp53lef4axpffr2u25zzq34rw@ktwndrysdldi>
 <CANruzcTZZhrkmczVD_gEG89odJ7ahBBOZEr_nsd+R+2vyvPJLA@mail.gmail.com> <20261214-punkrock-befruchten-wahlgang-bd0d71b822a2@brauner>
In-Reply-To: <20261214-punkrock-befruchten-wahlgang-bd0d71b822a2@brauner>
From: Sourav Panda <souravpanda@google.com>
Date: Mon, 14 Dec 2026 10:18:15 -0800
X-Gm-Features: Aa3M54qU0SJax-iiARVMTNrJ95TjJzyWW9RUB9VjDdMaG4o3iqsgPsjUC90ay74
Message-ID: <CANruzcRKnGVyHQ+A_hKrvOSstpTALKveT0Z+-_R7=pLREQAyTA@mail.gmail.com>
Subject: Re: [RFC PATCH 3/5] vfs: allow fallocate() on character devices
 implementing ->fallocate()
To: Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, djbw@kernel.org, vishal.l.verma@intel.com, 
	dave.jiang@intel.com, alison.schofield@intel.com, 
	pankaj.gupta.linux@gmail.com, mst@redhat.com, jasowangio@gmail.com, 
	eperezma@redhat.com, viro@zeniv.linux.org.uk, iweiny@kernel.org, 
	xuanzhuo@linux.alibaba.com, shuah@kernel.org, david@kernel.org, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 3:38=E2=80=AFAM Christian Brauner <brauner@kernel.o=
rg> wrote:
>
> On Mon, Nov 30, 2026 at 10:08:28AM -0800, Sourav Panda wrote:
> > I was trying to keep the errno unchanged for existing character
> > devices, but being consistent with block devices makes more sense.
>
> I'd keep what you had. I'd rather not change the error for all other
> character devices. EOPNOTSUPP might cause userspace to "emulate it" and
> that makes no sense for e.g., a tty.

Gotcha! I just posted v1 yesterday; it diverges from your comment
here, so I will fix that in v2.

https://lore.kernel.org/linux-mm/20261214030448.2826328-6-souravpanda@googl=
e.com/
