Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798241154;
	b=TcJ0D6av8E3RFCGsgPbmETlDiQGRjZNE7atedNPRmzr+kWIAEsrZN/VXd4uqLj6n4LP7
	 94R0MXBFXoI7Hgn4sM6HoNKoZyVimWiRK3ZqdREE6yzkXNCOHQGXt57GYJh5O949WOjEs
	 rHOupFfbZLk4g9O/FZZnLjmy3mcZrNxrCS89zUiCojAXD3dhWKAJ1cS1seD07bEVz4LEa
	 nixf1oFgkrUxem3eavs8nzhLJISbA8dcAvxviuyX9WjFcmVbmsbI4achXfzNoqpyw47kx
	 GJ73ZX0qbDWweOi4SQ5nJosyjzkOuBM8El+hZHJu84ckIDQz0AtGSpA9lA3GKX+Gp2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=EiRE57APstiFvrBaoLPdlH2UvubkQEtx8qlP/bBYpdQ=;
	b=CF4vwjsfvx51FdcxE45C6JbUvqaYvbKqSLhz06ltmKlO1dfDZ08xAOv8aVoYT2/vgqe0
	 9GCjI6wmWb3VOkCbspo+x8aw/Qpb4oLM2B97qN1BK2F+2pnT+Wwxxoh/oqdJt+srr2kIM
	 KnGVO/8TVd63NUFy1dSEOG73yZoBXKsz4jdVoTRPd5ctJwy2yogvk3lx5oogUykGbMhFn
	 XSCXLP8ICM7pP16Xj99khhZ+ldOQgLTl94kQHbllLcCvLPEo8YxpjIg18gcNo1BuSFsKL
	 /z/U2Ocq393lhuI6Jtmbqubd2+8ouRdMnmlVbEgR6hoNNO87IG5dpgtoVhQTYnCy2Sw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=modal.com;
	spf=pass smtp.mailfrom=modal.com;
	dkim=pass header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b="axBJ/c1S";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7672D606A31F
	for <virtualization@lists.linux.dev>; Fri, 25 Dec 2026 23:25:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7672D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=modal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=modal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=modal.com header.i=@modal.com header.a=rsa-sha256 header.s=google header.b=axBJ/c1S
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b9217a01f6so27742767b3.0
        for <virtualization@lists.linux.dev>; Fri, 25 Dec 2026 15:25:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798241153; cv=none;
        d=google.com; s=arc-20260327;
        b=i5noKOkjYOmc+CYSsFvCU+lq8BX5ckyC7NCfSEbUnWsmHDU/wJGxS5diD3Wvn7ywrP
         ysmWrUiLBkxfOfE9EjwKhkLpcl7XVxmuVHdtFmBWYKE20kow7EATBQch3HrPuP491Lgq
         wv0kV9cQHyvCDL6FZKw+5zFds0FlIrXmU8EWyGuwcuqclydlBABHD0ebbmabycvvzZHG
         +kEDEevwK+NIkkxxJ6O4s1n+y4KjaUkKTMR/W+ggbnlLMos0McFz0raQ5+NENw0SYcsw
         kGZGQTQ28Spkls6OlzCwlm645w7en/LsqTpyzjkOdjx6jzJTmOGCLJpRnL6/rIsAyDZI
         3ASQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=EiRE57APstiFvrBaoLPdlH2UvubkQEtx8qlP/bBYpdQ=;
        fh=aKgmitijr/v0smpxkMmblKuVyPA4z9e/7ft3CBWF5N4=;
        b=Kma/lAnA/eGxNwXXglQ/2bNxfkRcY1JsL3mr7Ny4SMGO0jRoKkQ90OXzt4f1hqIAGp
         lcX9j2H6cu94ctkD6ep60EAe3PC9W2tMhTuydJ9JEp3XZFcTiIIKhIc12h/mXW4whaZL
         1PnnuV3EvFoe8hmmr5YM86DJ2Dygmexwtmp8VVsX/5ge5sD0K6bVqfz4Zhf/V8Oq+t1s
         H+eoTeKCNt5Rvy4wAxvVJ84mS7nld3OlmzGVgcpo5RC4P0gGd+ItAXyFGaR9she7bY/6
         2qFY1QxSNdUelxEJ0y4k9umVlBMeajwSB0GQnqIq59j+j9XiSrk0oBQPouHb4RZ4c556
         oOZA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=modal.com; s=google; t=1798241153; x=1798845953; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EiRE57APstiFvrBaoLPdlH2UvubkQEtx8qlP/bBYpdQ=;
        b=axBJ/c1S0IOtFYRzTZ9nVE7oB/afbVvIfsgkdWDKUoXaRqFB9X1delJM6ouILN30O9
         KuQRmuFbWO2iLtuPlwZqhRiv3EwDKcy8QpmDaHzema3zr6+s8mHFJnEQBD83U3WUFfLB
         np9pBXiQq/Vl0x75xQTCf/ld0eJxJYSijueXVpwVeS6a78OtI9YLH+sgIJ7BAks9v49i
         4TuJbuupZahGareVcDPZlgdLtM7VFhH2ehgfau1fwbiCJxRc4BfHpAwqTy6sAgY/IM1V
         GzL0veSYIOUaDn2ui42H47i6k/AkYFzDzrNx2L+g+w84OZsAmYlbwf3YH4pGyt5WCjey
         ZMxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241153; x=1798845953;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EiRE57APstiFvrBaoLPdlH2UvubkQEtx8qlP/bBYpdQ=;
        b=vrZp1LyEYDxMBbuZaNbQogX0Xq+EkJcpsR4is1VhqnuL788g0xvSvWb5KKYROVEUC5
         aqBfp+x7Ox9S/U7FETZh7yRKVAP5CrdvWHcMxycgXr+mjftt0cCTIjJOC2V+NhSxuu57
         fzqo/pzU8yjuu2OEPcxfx2wWKBpvNTOMzSV5h84Pb2Y3oUbeonvzwvF+Ps1RPbq4JSfN
         lON1irXaV5FTd32ngP4SjTguFuRPrBHD8vfaNwYV7vr3+QAyfI38c/+ZR7ZkCMMmztFn
         5S0hyrGYF59c2QZ8lgy5pUv/6Z2kJWnaE0LQsjceafLOQ77SUw7x1+O9jAUr679vhC+l
         BK5A==
X-Forwarded-Encrypted: i=1; AL+hErH4TQKRiY6KEZkKBplzBuXyuCa4XZC2ta1saNSQQ0LqmdjKewPRCQJfio9WqeymmB5ZOem+KsaTs3UFXpUVeQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHaASc0SO/dM8rxnATT1qwL2RlYgkiOH11uqDLKWUDYx7REyexZ
	3o7/QDuxtbn0+Dm8+C9CG88SRSWldU6YCgc8pGb25vGRR5+uH92l9E/2Wq6aHO2sWmFQjpzKEKz
	clQ8zrdvAhxb8Puk25buvu4PVouGBARx5iyloEMaTcw==
X-Gm-Gg: AZFdTZcn4dvc9udhaHE7a87dYUOs3lwY/7Bg2dzF9IwCIk30csIIcqy/ZVYaVNez3br
	NFlJUlpOxStXc93SQMGQgChmbKLo0lrpM0qX4I4Qz7x1vFos8L2GOInolpA2GNdgeP/pj1aoMjP
	W4t45te+CYjX26GkOLdSuR7j7frEKVcCBKOkf9jOx+IJWsoxlkbvyOwGTvJ38V2v3HTRLo+N8oj
	eUrbZ7EiAO//wtg+mBD+7NI0JtFZcodRy++kSpoRuP29a/xDW4HybqU9B/Fhc2eBGk0UtiJKc47
	InPymAYBoAbY3sFSNbdekVpK0P0FtRNHNtHlsJEJzt4bIFo3DxWZDUmdqL3OwmIMfb1Dc/RXmB3
	MtvQ+FY/cdgXtpUAer8nVXg3JkQb0ZL0fnWIg3Yj62x2z4zcwYxcACoIfO5vdLZ0KpQw3lR9aBs
	GcC7Z1Fsepk9Hq96U=
X-Received: by 2002:a05:690c:9988:b0:8b9:318f:b095 with SMTP id
 00721157ae682-8b9318fb4e0mr29125827b3.57.1798241153366; Fri, 25 Dec 2026
 15:25:53 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261221-samridh-virtiofs-submount-release-v2-1-9066c8b75b0f@modal.com>
 <0a3395a9-69de-4d02-953d-a7946e6bc81b@kylinos.cn>
In-Reply-To: <0a3395a9-69de-4d02-953d-a7946e6bc81b@kylinos.cn>
From: Fnu Samridh <samridh@modal.com>
Date: Fri, 25 Dec 2026 18:25:42 -0500
X-Gm-Features: Aa3M54p40hM6w2OyTGUdkRtdUWkIHrILDon8ru8BcZFvLQ7NKxPH87hgwvDoHJc
Message-ID: <CAKyepcTKRAOWxtzyyo22DqTXFEdGCZ_AzT5-0U79caSVxMcegg@mail.gmail.com>
Subject: Re: [PATCH v2] virtiofs: wait for pending release requests on
 submount unmount
To: Li Wang <liwang@kylinos.cn>
Cc: Miklos Szeredi <miklos@szeredi.hu>, German Maglione <gmaglione@redhat.com>, 
	Vivek Goyal <vgoyal@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>, 
	=?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Greg Kurz <gkurz@redhat.com>, Zhihao Cheng <chengzhihao1@huawei.com>, fuse-devel@lists.linux.dev, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> A normal close with ff->count == 1 sends RELEASE here should not
> be counted.

Ah right, I missed that. Will change it in v3.

> For virtiofs, asynchronous completion paths such as readahead and writeback
> should also be modified to call fuse_file_put synchronously.

I tried this but got a deadlock. The RELEASE is sent from
virtio_fs_requests_done_work() and then waits for a reply that needs the
same work to run. Setting may_block for those requests fixes it for me.
Is that what you mean? If so I'll add it to v3 as a second patch.

Thanks for the review
Samridh
