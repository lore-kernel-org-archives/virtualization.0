Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798788789;
	b=QzEuMtyuT6p/RRgOk1hk1/qB++RPjK+xTJ7t6lLJEpdSfckYDyCWaj/AG9bRjoF/pfAl
	 rOCQTo7zxfYn2ZvaVhQkhM2Ys9djYzI1xQE2K09S0NirSOqTYVGvMKURBI5I1S/Egbm0z
	 EhmlQ+wdTS7byXCOz84kDblQ/EOqNj7HlkWS2M2oCOY9VvmWhugVCK2beqfF71VnjiHWz
	 d2QkpsZVcSIi8UcR0Q1/d3D1Hi9CPQPML2JqlRY3Qdl+VflJqTh1eWNGq23KUrgc1F0+/
	 AspPHsWU/EpfoyWJlQwGIaMZwbV0sKYLvRLGQajjdzploJ+luQeRRfx/QEOdQYcURnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798788789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y7CMHfxlhnp0xjPIfGzuZZFgmR2cfl8O9PzfKr0oFO0=;
	b=e+ISBnVba6oZn8yC3YJzZ3oxM6jzHqwbnl8QXOn0UuXUOzVrmNIsfYoQ507i6MTDODjf
	 EL6YuHvD7+O/u+/qt5LZuTgo//5g4lWhrY54y3kMayLR2MtlMe4wvwD7cLqtU8dNtbfdL
	 u+yZoKyHQ3e91NvucRdwOYRo3KCEpGorK/r+Z4T8a+NmDc029eUFk/xdnA10IT6yasBJl
	 lCQVjXruJrZB/X5B7DzTQfLbcy1GYrzuaTsfFvNXUAPorJm5uRLMjVVE8V1FcTAhkdtQZ
	 meBttYv5EPUTu32U+2JAp9Y8mF/KOBNl3jI/MRLeka+zV1WG8+QpVVFak2fCjbz6mpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uq6ZebD4;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3B39606A31F
	for <virtualization@lists.linux.dev>; Fri,  1 Jan 2027 07:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3B39606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uq6ZebD4
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b546061d58so4738219c88.1
        for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 23:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798788788; x=1799393588; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y7CMHfxlhnp0xjPIfGzuZZFgmR2cfl8O9PzfKr0oFO0=;
        b=Uq6ZebD4TZdEjK+l0jQaGRafR8bke9tbvvm++K90qx5FLqYWQI3bFfcXMuPmMq5K2Y
         6APPfb0ghPplvyLdze0wJQJuXxfhP5Nd6zzV4NGApbIEUzP7IANVvTe0t7rcgMj9DDiU
         PYKze5TkiYZt7M9SED6CzCia1rz7CRdGjKoydEov2a+5VdNqQ590NVN0ym7fhYx4b9Ws
         f5pRZ7iD8rx9k56zj4IyslsORe4KSlXzQgtec4sRrHUxSSpgaF4vtosEqEuVKpSxA6lu
         8Kf1xQTcm54dTDNK5itt9l4fbdb7Fk2vctPsuPDEyg5Gm79wC1Mq53lJYyjjJJKRfyoU
         Gypw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798788788; x=1799393588;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y7CMHfxlhnp0xjPIfGzuZZFgmR2cfl8O9PzfKr0oFO0=;
        b=k/ysLvUaYFe0p9h2eI8taQUsJVoP6x8yooUP9BlYTrlqEwSyG+IsdrcsonYHi9E9WX
         cRWkkm7u+LDhUgsyNFjjFUl7w7A/c0LLmfi+x+a40kItbhilCD6v7XHypVADVbNflkVN
         R5tI8R6dc4b1icN6L0yJKG5JH+qM+iLFAjmimtfIJsSaGzXhNYKWaqigz+bZ/lKKMnd6
         c72zPNoBskNDp7vwHE2BcJVrkBAtYwL1Xa3e8YUW2kZMuJfc1xuqBnP1mHJXmT/ZbEAr
         WiTzZKegtLORU0W3zQXR0fgMqCbvG1ynyvFRkrIsBOB/zBkDYtHZYd2TNjTLWTY+pkag
         qIEg==
X-Forwarded-Encrypted: i=1; AL+hErFrQwMz6sl2BV80pd23sKd9jSmatBpK+QPwj02ArU9SYe58WMyjg91oLTHbf8wWYwmOXwB/vnbBGU3PaBoZ4w==@lists.linux.dev
X-Gm-Message-State: AB4q+uEZ/KHDLHGFsAbSmvFwkrW/RPbsMVg+jPCED9tq4LAJu2mcd3t/
	qXfU7uOShGtDx0V2QW+HswD/f0C2Xq2bVgbwXADGOYTIS7nSjijYamQj
X-Gm-Gg: AZFdTZeYvnIr59n2OJui23Kw6MfF81Vl54sKIrBDRjOddkFQtoOhpYuWTXc+xoKHW6c
	meddMzRqRLMc0Oj9MnvszWYrmBdcEF8ioZuvSuHlN7PIupdfHXqMPXbWbzNB3m3DWlqqVDA2Yjo
	zsskTVvARuewyBi8hE3UYmVUjwedFkuNO62FYIBzsFYrAa12jneFJrmyy2eNUDUrlBMv1UaTwS3
	9l26+Uv2doR+OvRD6fyEtaQXAPfNLk0j3s0XEUrEzxBOWRjmKkPyvHMxKep8IT/B+5R6mPXQ2Pn
	aRp/RHeKOjKIJsdNJzoTYlbMGoBMgyEKKlD0BUg4fOshCRScLsBNK5ZsgUcmLqrFrahfNZ6Ok96
	InGJoCU1WAj5P9+G8QR2INnEwyvh3K39VFt/8LEzYtSUHOOyoEcXDTVO076ohNBgRyaJypBXMVr
	m8YyS/pXQaNjrqS4SM6KbqbGvFw6uvPhdnBIM0CPimII6qrIowRe6JisxSGXJeQrhLr3X5r/6TQ
	WYoxOMgklmzvdMM24RSCJ8X9khbxPAAyiwBgNrCX/VxWXQHTapeVmMJ1d2i7/0A9B4F4Z/r3ML6
	7lhzlkqneyVSI21d/VHUrJSla9XKBrGs5BM=
X-Received: by 2002:a05:7301:1484:b0:389:e910:b742 with SMTP id 5a478bee46e88-38b27960634mr49193707eec.32.1798788787931;
        Thu, 31 Dec 2026 23:33:07 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm76688390eec.20.2026.12.31.23.33.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:33:07 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: Alvaro Karsz <alvaro.karsz@solid-run.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	virtualization@lists.linux.dev
Subject: Re: [PATCH] vdpa: solidrun: free virtqueues before unregister
Date: Fri,  1 Jan 2027 15:33:00 +0800
Message-ID: <20270101073300.3621458-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231203021.3227293-1-0xbeac@gmail.com>
References: <20261231203021.3227293-1-0xbeac@gmail.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, Jan 01, 2027 at 04:30:21AM +0800, Yuansheng Yang wrote:
> @@ -1104,8 +1104,8 @@ static void snet_vdpa_remove_vf(struct pci_dev *pdev)
>  	struct snet *snet = pci_get_drvdata(pdev);
>  	struct psnet *psnet = snet->psnet;
>  
> -	vdpa_unregister_device(&snet->vdpa);
>  	snet_free_vqs(snet);
> +	vdpa_unregister_device(&snet->vdpa);

Self-NAK: freeing the VQs before vdpa_unregister_device() leaves them
accessible until unbind completes.  Please ignore this patch; I will
look into releasing them from ops->free() instead.
