Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502097;
	b=N1vqd+ZUYk3aDaNDue6QNKYay8W4faMFt/db32ech/1t4suXwTmA67DrBFkxm1+cN9Om
	 NJW/I2MrB6bQdiZs8yGFxhDo+YqpWLWrx80yyb2I1ZJY32qeY1RJ1g53bDyDLCv6/s99v
	 NB8m9fQUmf3Mf4Wj1fLe6gO9+acfWZUSc61TqTblJ4eKczOKC3dhuv29zsakR69UV0+7v
	 OuwoBobDOBZJSf72Hz+oAktX8Y8FEx8QPciZNeDgxmnum2LE6jvHkfL80GkClctLDk2I6
	 mG5+LFhZABUglZRa9KsYEX80WrqrhHP0adjC/5kejDsmy5OnvDK4SUkC+KVOm9es8MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
	b=2T5aREpNNJAcLkQ9DWWTaZYpMsqOlnloz1/eHEtwYQIx/94+FdtbBt6dcqAs1aPWqXVU
	 HXqddWZSrjbrpADR1bnK9a5zp1w96jOUDBxpTbI99y6Dmq5fz2amv54LJrR800BC4t+gK
	 W1BItXcU4DLhF0Vquz3mXUCy6AQERgi3ungsVsJSprJ15vuylvxrA3G22I/AbwfbgjwoZ
	 /rdRm62B+0GoBhzPGU6C+DlVS0YHn5b5sZGe/m3CgnDRfxNAYBICYMoaiXo9Z+2iGkWsH
	 renIkmPVT1a76fN9VpyFbmQ9zojF9S8qBVKCLpgyTNBz3tLpBIRBoQIYhSq9M/KSVDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FsAKA8v3;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FCAD606A332
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 10:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FCAD606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FsAKA8v3
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so320975f8f.3
        for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 02:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797502095; x=1798106895; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
        b=FsAKA8v3Qofdja6ubsmrWjeStD4lugmm7A1YsBTCVr9DgzmqhV7u7Fy3zRMHEydDZG
         3U6C06rCjZ2uYBF4CRegp7GTrgNE9yVQ9m1Y20rYmcTC9RHX0AuEGU77q7lj+RxB3/KZ
         xam+h1Hcc+tRTULgK9LdTj9fvl6gclPSgG7xQqJ4+7EiqKLA2Sa0AkvhYyvr987XNJQd
         JLCD0kfYw4Z9n+7832Q5VM3OvSIdLpfhEbmFcOCWTjM0WKADqCfD24/cuilnMasvqADo
         /TV+Bl7TPUajcGNJF4X2JJQld4gex1BReuHZGzjXnXxNYu/4A9Jv3sRSmDEiRO+E1BoT
         hy+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502095; x=1798106895;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4hEo64fURwq519OjRA7n0uB/lUSlrtDw9/xLC9MGr+c=;
        b=Qb7vhh4xzFUl9FhupgiIxRULHj/ZFaMPJlIddiD/xaQEwb5I9uLg4tIK4le8suyxJv
         rmwFFc0iJDgad2aSCIzFcjZLEV62x6YDhndrC7jiauc/HGyLfiYD4XFUjwt2zYCiS4vv
         Grya47B3P02j82cfURV/kVAHU1/v19Q/Ki7N8eTH66EDCDCa7R9Pq4BeRK5zpzXF6pjG
         a401eaO7EO5B9LL182vEaXqEKHK4jENpsBWcBZ2tzRCtYgUZOP+gJpjIVoihrAH4PtQZ
         4Xe7FhivqiDCXCcmWr1HZRiQq3f3Thkfu9L780Scg/RWBqSd7STmEvBaKhYdC5igGIZY
         zifQ==
X-Forwarded-Encrypted: i=1; AL+hErFs5qcF6H1XfwJ0vzmm6uWDXS/RM+/x+FjTVaGF/RKPnDxe15T3untWSVbpX/LR745XlKt+Ss8MmYPr5Nuo5w==@lists.linux.dev
X-Gm-Message-State: AB4q+uGkIGwHDpRkx9KTZ0Lzg4FbRRiOxTXlRkc2DjVfakMp5g7ay9o4
	WWnBMt1k4Ob5C93VV8XAvKxEvCVD19ao0L58vVwiKQgziZq3lq0yVNkO
X-Gm-Gg: AZFdTZdXsreKtqW1ByXRuJbliJi329vpHbDmogyc4RxKjwseI4AskRLmlvNBcILc+53
	udnG+DwjE9X468h/bpvDQhbd/q+foQFqR/NVgppkbf+OmfkmXekkEhBzPRbcj9rGBpyC/J4sF8v
	Bop9qOq8SgSF7fPOZv6gFT8kCtqaKK1XCbDaZJ1540+xdIhjpmEedDuFNeQNFToUVT153QUqUo9
	J1DZs0FQ3ynH4OVF+aWHQ3PkG6/xZfTAdkD8YgeDss/p0NIZh0y30QM0cNz/Uxn71OXTkUcFLpQ
	RrRkcGIFczQOS6MFXkWhg995MHICYTbVTpttd+031uxzRS4NKEPt48vyKwGfPH68FTTuFSWUEOI
	FHazaV3XItluW/qsc+QksNMp+GvX4woqHg2macf5ozIJ4xKO/2UQlvtHIShyQOcmPXkfVDw/CLT
	1r6zFfQmpJDJN+05JvAhlZm5S29BEPVWSgH2ZkUiPb9Yin4+EPllU2xidzZK/W+shZxknfLUsFb
	fDAtDY4XJV9dR0MXlWsG+bWPY6jblolz/P4Zb05wlfGqAraWoisA6bsIwajNKKI5DJ17jdO9Z7L
	gvygbNXDKb26BGvDh63qL00lsJQzlOn0CKZJCp3HD1v2Dl0bpMfHnkmkpitVpjfRkhpx3WjFxDd
	GSt3xrrWkYFfz+ZIz1EmOUBfyVg14G48bz2mLHyIdz73G+ba7jK3N2ybAFBQXMmkaztafWKFgub
	ErOZezSHfZB4bhDw==
X-Received: by 2002:adf:e007:0:20b0:4a7:1428:13dd with SMTP id ffacd0b85a97d-4ec1ecd5f7emr1695616f8f.21.1797502094781;
        Thu, 17 Dec 2026 02:08:14 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecb42d4648sm254441f8f.48.2026.12.17.02.08.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:08:14 -0800 (PST)
Date: Thu, 17 Dec 2026 13:08:10 +0300
From: Dan Carpenter <error27@gmail.com>
To: Richard Cheng <icheng@nvidia.com>
Cc: bhelgaas@google.com, dave@stgolabs.net, jic23@kernel.org,
	dave.jiang@intel.com, alison.schofield@intel.com,
	vishal.l.verma@intel.com, djbw@kernel.org,
	karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
	ogabbay@kernel.org, yangxingui@huawei.com,
	James.Bottomley@hansenpartnership.com, mkp@kernel.org,
	jeff.hugo@oss.qualcomm.com, iweiny@kernel.org, ming.li@zohomail.com,
	carl.vanderlip@oss.qualcomm.com, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-cxl@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
	mhi@lists.linux.dev, linux-crypto@vger.kernel.org,
	qat-linux@intel.com, dmaengine@vger.kernel.org,
	linux-media@vger.kernel.org, netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org, linux-wireless@vger.kernel.org,
	linux-nvme@lists.infradead.org, linux-scsi@vger.kernel.org,
	linux-staging@lists.linux.dev, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, intel-xe@lists.freedesktop.org,
	newtonl@nvidia.com, kristinc@nvidia.com, kaihengf@nvidia.com,
	kobak@nvidia.com
Subject: Re: [PATCH v4 2/7] PCI: Propagate state restoration failures through
 function reset
Message-ID: <ayO0ilvHXE2GxnY9@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-3-icheng@nvidia.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217091617.24097-3-icheng@nvidia.com>

On Thu, Dec 17, 2026 at 05:16:12PM +0800, Richard Cheng wrote:
> A successful reset does not guarantee successful state restoration.
> Currently, PCI function reset interfaces return only the reset result
> and may report success even when state restoration fails.
> 
> Return the restoration error if the reset succeeded.
> Preserve reset error even both operation fail.

It's unclear what the motivation is for this.  Is this part of an
incoming feature or does it fix a bug for users or is it just a
correctness issue that doesn't have a known effect for runtime?

I'm all in favour of correctness fixes, but the commit message
should be a bit more clear.

regards,
dan carpenter

