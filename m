Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501930;
	b=oCnXyYOlMA5MYeYkjCZkR0Up+f1SomSrYD4ZARubTZEm93m6apzHhlilwYpoKsQjgNR4
	 DWCz1QTofLtBTE+yaQOso3zMbZGuwbmhKRiKArTo68O8u2fBoqVneFjb/crGI7PgMf0Ur
	 Y9mokQUcUcB+nka6scqn+EfAzE9E7gdaiMAL115xbYFBGR3Zr/pug5IYdUhnfKOS4ETbG
	 qiX4my43L6Y6+zF29Dla6gWuy6RtkiRS/Iq8b/bHkfytJpFmGs4xBHTW9m33ruvrMpv8w
	 cj9/jjxWeGQymM15bIW5ahww8q1nCtwmWwiiZjDi90v2t7PjismQd+picUCrTNu6jeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
	b=JhT7lKd/Q/A0zFTN3GJ7pvpg0vlQZ0JVAOj4WvWGMit7TTyfnITKPxy6KMqujLMRm3Er
	 rfSJFnXCEIE1k6xtdWcq0+ma1PrWBOL4xj6Xtb7AjUtr3+DafwYpMOJJWYKDDNoBX5pEd
	 QiTjaXeQ8WOeZLN+m6CYAzsOg3YHqUvijmsG0menuZise9yWhFaUC72jDlMMc7tLRYnBk
	 jUszuVTGiYmmj0qlirQRMXt5jwKJdl+DxGLmxBKb3kB5UnpmbYsusq9rwBeOHlVhZIKzd
	 lU2rOf5FimwqfbL+wuOPgt6kFNEtgNnyXfhGAZOxK/TtA++D0IFy93zENIoFJ1PoPhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f2W1TJzT;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95F21606A337
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 10:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95F21606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f2W1TJzT
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a358881793so342848f8f.0
        for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 02:05:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797501928; x=1798106728; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
        b=f2W1TJzTG/grM7tegotAUKjoqXxEOdm7OunEKhr+7uHLMcphUgxAS15KGxW/K3eMBA
         di17cgjJd6PskQiIwSio2LKHMa8tCq0mUyUwX5gx+N1knXy/mplL/ttfD4gRoiohYWtX
         bpCA7xLPNb3PSv2FttJgN0G9QySgTuA/S1EA6xKe558WzmgEpM8oaoV35kGmMuu5bt7R
         feenUXfywxhietok08EGSIkmkItBek5Ldc0r3gspP12DaAXiV+yCU9UNJGypge3AB6SS
         o7gtuOBYrz3D3o5NMbzFPaqOO4w9JFxuHbSVI5kQk6B0rDZeqm1C2FQZwrI+e6YajOGD
         lQ8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501928; x=1798106728;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iai9SbgY8yWxux37/x2K9VPQOuPR67DcJFZH84qTWYk=;
        b=R44UgK0rA+0fJnhUR2Df1W1G/E9Vbzac0o1qGOFOAH4P5al9V68joQR+C9xjgjZXVt
         jA4W26njqgPSbxEa08Wn4VyGYOhFWlTRfYvRDFN3+GYI2EYtG7JohiYQuAKJ9102AYcK
         BGsP7VT4gAcFPCV1mc0jP8g4manAg5rVqBLWypUSAf1MR+qUTELywsFwL+wthFSpQhcU
         BqnF6iYAcQrWklySMwO44Tpot/ZMXQ4ZmaqBrIAOkP6TbCu0YFzdZvGzLqG5EVM4TS0h
         uSHJ8OOCvKFrGpmAby6X1IT1EomwnmTFItOBxksy6IB2Va2Z3DQefIjfgbuw+FM6iQTL
         2n9A==
X-Forwarded-Encrypted: i=1; AL+hErEVq7QwfTpSrejDiFiEb0nIaHIMp3V7NjKOisqrem0KIaqQVvvb/0KpMvc/2JrHl+E+2QPB4qoicrDeBaTM6w==@lists.linux.dev
X-Gm-Message-State: AB4q+uHaNM+ws5Y6btqkFHIqaE92ih9BAd7q1KLlfLEO97N7ToKnMynN
	Zoyl1AAKtOYo/izt1AYB286InMUa4QTJbJqj9pfwj0J05foHImqE6g+p
X-Gm-Gg: AZFdTZehk27643Ntfqz2fEImscuo1snrZsQCOSOHkfCqxsNaCzETyJ+Yf6avg2RprZq
	FJWrgcot4S9WOQabTr3rxRKgSNwaHhCKDnqOkNZUmpsFWdpkocZxwRVwa4PVie3Mj/tyfIrdjRL
	dTAwj4vc4l3tTL+p/ZvWso1orUqVqXeoFs8qPj0HlcE/eIZzkpjaQ4T2ya98hST1zCsoc+/vzKo
	bU2RNUC5tjzA/hwWIaaqBlwQ+qFm22nfTx+N+mSpnS4tZRCb4bBGPVFn/6vdM1E/FN50aiiJ2Fr
	JG21nZs2Y4TfiG1b6ShfyzBm3Roj2qGbAm/JkmoFDXizE2aLMHuS7XnP1/12UO7s4DBe4dD8GPV
	dLBiD3QQg6U4kPcSz1t3Xx7+RYHdzvOq4Vp7BmAiFcIJOhuh2F2Dmw5cMSQ3Hk2k1Y3iWwBYLJD
	Nm8PRFP8cVXEwcMb8Y0o7z3IHC7hERDf60+6vIsEBhwLzIX/43egVjlucIA3wgwBfGrlwA4qWRL
	Gki48mUkBXOplZBovGzZegikmWM4sKQ4oK5ZipaFyFw4/6ozmmStQqR84Voc+wFfbQvF2SRkXsh
	MGEK/ic7MXhAbKdxHm07tyY7Hpccb7lvxzcIllJQJ5F3cPRtp14DyIJkkZ6PTPsIHtxUsWyD3Bo
	ruGmsdkeKK/vekqSckt5fwtKQHs5BcLkM2exQVQmjR8TsP0qdrflvROrxEBx5+JiT2HWMwF84S4
	8CRE7mLYj8+k7Efw==
X-Received: by 2002:a05:6000:1445:b0:4eb:65e7:b4b6 with SMTP id ffacd0b85a97d-4ec1d987fd0mr2318245f8f.44.1797501927657;
        Thu, 17 Dec 2026 02:05:27 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c32805bsm11514839f8f.41.2026.12.17.02.05.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:05:27 -0800 (PST)
Date: Thu, 17 Dec 2026 13:05:23 +0300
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
Subject: Re: [PATCH v4 1/7] PCI: Report inaccessible devices during state
 restoration
Message-ID: <ayOz44xa6bs0y2mW@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-2-icheng@nvidia.com>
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
In-Reply-To: <20261217091617.24097-2-icheng@nvidia.com>

On Thu, Dec 17, 2026 at 05:16:11PM +0800, Richard Cheng wrote:
> In pci_restore_state(), the origin assumption is that the device is
> accessible throughout restoration process and the caller doesn't know
> whether it fails or not.
> 
> A device can become inaccessible at anytime. Continu restoration can
> trigger additional errors in such case. Plus reset and state restoration
> can fail independently, they do not guarantee the success or fail of each
> other.
> 

What does this look like to the user?  This sounds like a bug fix but
there isn't a Fixes tag...

> Check config space accessibility before and after the restoration.
> Return -EIO if the check fails so the callers can decide how to handle
> restoration failure.
> 
> Signed-off-by: Richard Cheng <icheng@nvidia.com>

regards,
dan carpenter


