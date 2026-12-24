Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101976;
	b=lzJ19M/AQzcAnnPOt6ratlxcHhmsFsHngbHaKdW/esXwviTJE1elkNDThRjiM5zAOiaP
	 zinmmSxXnrHEn250Mzaw7Au2iZj6Czn9X5uWWg0KjtrGo7ZCHufTRh3fG2BMucuq/ZYjW
	 hdqXaLFy+fiTwQVQ5v3AVhfn0TwhfASSWrQizgmxhNTFX78b966UGijvEut7eHAvlM9tj
	 vhzWLg4Q1v4tRFGKt7xomqVIgFwAw10tp2uNVbKbKzcdB1tgcAXLd/8JhEGG63gNPjvgx
	 Qpi+wlO3M9LfZheGm5DEERNm2K7Tb4gjTYraQkBtodDQWzu1F72Sv5jhEismGHdwaFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101976;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=Mp1vwx+L4yfdNZfLF9LYI6HRDnlVYJWNOtzr6ORDbGg=;
	b=Vcuhq020G1hfmnsBnMOIHllVaXOrst+EgL3m/DakGH70n/1sHlb1r8pmXxYdo9snV1yJ
	 6sk5EP5KWZOwIm8JVYbAvyisXuu4SPh2bfUpM4MkHNFZaO6TogoYtb0SjHVy+nnZdg5CZ
	 D0jgbfRbhi2lEZcYMBMxHkRTFvOmUqWV8VnvkakdKR8JPggFYWTpr+jIaacV6O6CMdtvG
	 28sUIcUaVc6i9PgoXLbr0ASIMXcL3K5XFZDb22u1G+5td4Pfk9gha/VJdJqCJ8gAMjPyO
	 a2OyTVIabLlGq5IFr0akgYovomrt3Rq1Qh4UmJ+lSO2udsqH85QcKZSpm9bogP/x60g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Jy/Vi2Fi";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2180606A322
	for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 08:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2180606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Jy/Vi2Fi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798101974;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Mp1vwx+L4yfdNZfLF9LYI6HRDnlVYJWNOtzr6ORDbGg=;
	b=Jy/Vi2FieMiIQ+j8FhcEX53k/j2ccA1X3w3g339Gdh0H+niVzZ6L/by3UOMfdJlMgmJjgX
	0h2vP48kyB9EyTcuv9aCIdqcvRHkYmqzZE2Bqjjp1SzU7uPIk+d4YZ/6pudUM/ZExDWaOW
	ujXpK8kJTLyA4qmDy+mLnVDxDYggXR8=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-128-nTGXebK2NcuEFOO8jFeqzQ-1; Thu, 24 Dec 2026 08:46:12 +0000
X-MC-Unique: nTGXebK2NcuEFOO8jFeqzQ-1
X-Mimecast-MFC-AGG-ID: nTGXebK2NcuEFOO8jFeqzQ_1798101972
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bc3915415dso24319865e9.2
        for <virtualization@lists.linux.dev>; Thu, 24 Dec 2026 00:46:12 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798101971; x=1798706771;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mp1vwx+L4yfdNZfLF9LYI6HRDnlVYJWNOtzr6ORDbGg=;
        b=SnmgOSaQMd5F7UgplFO35Pr0qdL9fvEuITDGfl0vpNsIR9IMNQrlrX8h25i4ZYipHt
         n1qn3YYNqFFL/+EC8HKbfOcQWq+3mVIwTj5ZNUt/tZUcxze/5Gk/C+NImdZQ6ecW9c+k
         RZh+CEoMhZ+up6eogDK39NpVHzOr+NJK6S7UQecTY2pOayJEkTb9EHr9LQMunn8Pn++t
         QcODuVOiBrpExI/54ferd41rZZ5vCekKq+BuEClERFYUtES8mCn70DGfu0ZYlAeBQCvM
         kHn4f0rNJrHwYTjfkm/c/sa5gyYENHsdYlfOAkjt3Gl86d1H5bhgVIt6JtvWX9FAjjxq
         MsSw==
X-Forwarded-Encrypted: i=1; AL+hErFhQovkt7R88a49T36Hb12XArEr5hvCq+MBPfPYPyzrzExT1++n22KQwkko1ZveUdw+I3FWfBEuhnUmlrlSMA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEvpG4X25S0IY3KiA74C4YFg2PlD/V0lW0CB6mt1PXI5HzNGGmY
	AL4YATvsaej21XGSask9z4oLLTYJxZmDSJvUz5mYUAnZso0IIUbPg7IwoAbmutO8t9Xx5h8X1i/
	zKRGJ332XHBmmkFaoi4311fhlUqBcoSrDgLPn95TZpkiL1qcExkvSuKpxY5eVSchzSL5r
X-Gm-Gg: AZFdTZeVK6Pa82EGwehkvWZDP+QvB5eboi3Sa7qNoi+kHs9LN+h274u9deeV/hbc8il
	TXcweSNN9GonCsmz31xCJrB+kTvlOoCOM9ShMmOwePaSazHc0JPtWvFFmlFXtbY5PeTOyUA4Dl4
	AzocRkS9jmmr+St0xew3Pr82TQpqBfAjCQeYhoEvp9JiSAFgpCTaGiapGrDdO7PxyxCw8oaQ/VC
	5tnSY1sJgMP725kA7vOcRuFVjifI11CPVRrptR+1N2IRtyfdR4r/uBQay2NCg+mcfekioi7VHJh
	vYpd8FyR76pW1KBZehMAo8yjhPFdl4xIaj6CnqVs5VMHsfIfz9gVKc8TL99qZ4g4U2meVxHYkL6
	STAnC0ADp4IXvFD8kKW/a3Vm5HgIBuaFNSAbhQzYD7tCtwBOI4GSoBw==
X-Received: by 2002:a05:600c:310f:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bdcf8b07cemr146675815e9.20.1798101971383;
        Thu, 24 Dec 2026 00:46:11 -0800 (PST)
X-Received: by 2002:a05:600c:310f:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bdcf8b07cemr146675305e9.20.1798101970907;
        Thu, 24 Dec 2026 00:46:10 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm26556868f8f.42.2026.12.24.00.46.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:46:10 -0800 (PST)
Date: Thu, 24 Dec 2026 03:46:05 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jean-Philippe Brucker <jpb@kernel.org>,
	Sumit Semwal <sumits@kernel.org>,
	Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	Saravana Kannan <saravanak@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
	iommu@lists.linux.dev
Subject: Re: [PATCH v4 01/25] virtio: Add vendor-specific device ID
Message-ID: <20261224034535-mutt-send-email-mst@kernel.org>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
 <20261224-jshekhar-dcp-v4-v4-1-cc623f1deaa0@oss.qualcomm.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-1-cc623f1deaa0@oss.qualcomm.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: rQoczemv4vWq2jigsW2l6LI-uu3THV0yz4iKlVV30HQ_1798101972
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Thu, Dec 24, 2026 at 11:27:01AM +0530, Jayant Shekhar wrote:
> Define VIRTIO_ID_VENDOR with the proposed device ID value 52 for generic
> vendor-specific VirtIO devices. This allows vendor-specific functions to
> share one VirtIO device ID and be distinguished using their vendor ID and
> platform description.
> 
> The value is proposed for VirtIO TC allocation and must not be merged
> until the ID is formally allocated. The DCP function driver should match
> the generic device ID together with Qualcomm vendor identification and
> the DT-described transport.
> 
> Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

Right. This needs to wait a bit more.


> ---
>  include/uapi/linux/virtio_ids.h | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/include/uapi/linux/virtio_ids.h b/include/uapi/linux/virtio_ids.h
> index f9056af0c622..9a8b6a6a03a4 100644
> --- a/include/uapi/linux/virtio_ids.h
> +++ b/include/uapi/linux/virtio_ids.h
> @@ -70,6 +70,7 @@
>  #define VIRTIO_ID_GPIO			41 /* virtio gpio */
>  #define VIRTIO_ID_SPI			45 /* virtio spi */
>  #define VIRTIO_ID_MEDIA			48 /* virtio media */
> +#define VIRTIO_ID_VENDOR		52 /* virtio vendor-specific device */
>  
>  /*
>   * Virtio Transitional IDs
> 
> -- 
> 2.43.0
