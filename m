Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502663;
	b=GLdVZ4JrNuog6RwpLZdspiscmIDORhmWwtmrzoAJuXsnPzVFp3gFnQUWOvVIeG2tjaWr
	 BQMU8vEAjVxRF8AYQigdCB+BIifhAk0GlHiJa7o7J5m3iqIlsRfpQQjWZCowcLusAlDSg
	 Bxmhs+icHpU/ZTjkZWiBmoqe/+lXP9zFncOcQ7wYW1FUtN3PK7VD69d96Tem5Cwr2s1lC
	 vy3BZDp4jpNT8w69MMCuAc5Rg3mvQZ1NIOXoua7WAeF80iEHuNWMYdTX4PlNKVBwCL5YZ
	 KCT41Wp98fgemA9JcQnxT8+8MG1vy0UAPo8ubxsMNUNnFFFxyU6x2iXW0ksehT0QT3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HauGxkDczullf9HnOOB7qhHUNCzeDel/zHL5UfNxOxc=;
	b=QUk7OV1IgrNDlamgSKQ4I/apcJJx3S1KKc0OpPMa84qj2hG986Bqdhnf/6d1ad0HTEmX
	 57U1xI56zh2h6JL8hodWi/+3RGf46DcAKyBbevhePgjCYInoNY9OjNp5Fh63eSgTpGhQ3
	 sq/ESXH320nm5Cg+qMzPfCE3Whb7AHahrMV9a7entOOqPCCaQHK8SfcSaCrCr3s5b8UN4
	 RRjkkek7aB+rtl9Xo/OKCQLWhqfozbyKZVDtJ3wyrnb3fFay+4UwN6o2RqpsfSLvGFFCu
	 MQk2AHA8qNQKyHiJUoxAX5l3M762/rjPqPmuLtW39V4cq+vhp0ooNwFVsNXoq3UXCiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="JOK9/y9D";
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EE12606A331
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 10:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EE12606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JOK9/y9D
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a9be758734so301829f8f.1
        for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 02:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797502661; x=1798107461; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HauGxkDczullf9HnOOB7qhHUNCzeDel/zHL5UfNxOxc=;
        b=JOK9/y9D5h7PqlAjKSrhB9mNVOXdT1JM80t0jqCOywpsIhso5Xyy7ALvVwkaa7v+Ug
         Syz5y6UEk624lJK6CrQ1IVEEI18tbbi5SW1GzxKJfKN+CzxW+NyFQ9v81t6LVdUU+0q3
         ZKh3rokitG69GZvqlEXM+7RBPy6CT+a513TmmjRUpIQAtrnafa33bEKb+CkN+1U61pg3
         hk4k4uAOaELXRMg/6/Indu2//s6gfDlLyVHNuSlmlhavhjak5lmF1jJPMC/nthhwJfPN
         AtnGutSE4fB6I9Paqgs+391MSusFF9EhbyOllyp6voxtjzfjh3/TFI+N6IEhbeNNCYrL
         +cuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502661; x=1798107461;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HauGxkDczullf9HnOOB7qhHUNCzeDel/zHL5UfNxOxc=;
        b=u48TYm3Yf5CkHb79y/yfriWLc3A6gNTiy4VMxgN+/BGJdKlbSTuWkZ0HCllX85Eue6
         jpQjO9R5sIqak9uB0QzS7gBxHs4AadJDA7IqMSvImEIIZp0rMbcCkQwjKyveDTEJuAXn
         Scs75S8pSE9kvEz58fmR1iL6qTLYIChb2FCXH2j4JcxrpDAXB8uLUpOV5BW2RJZC6N72
         ibY2ZzVxgeWCS8LP8wFioOtkzCxfWMZNx4MEbxxHBkyUC6wUgjbYDdF0jqmttxAsl038
         5DQYPqAu1F2/GBhIQXUwbwYgfwxT2O2NtzxrGpVjWKkaohZzJl0CABHpDqf3mM0P1Vj2
         eIWQ==
X-Forwarded-Encrypted: i=1; AL+hErGnynazAkG89iCJ45iv3lw1ntGhiv15dR3Nd1BcEM9jCdRKemZjfAF0S4n3efkjK30C7TWRFe4Qnx2rH7fV3g==@lists.linux.dev
X-Gm-Message-State: AB4q+uF1fRoyasuHRpgnF+A0FJVaKSURf7J5Qhvc1Wd+KABXC6d6tzpe
	Htm226oX6Bsvo+xzviZoQfPUHJaQ7wPGD8IB+M1BhV/iaLWvkMhoZ0FP
X-Gm-Gg: AZFdTZf0ISothYEO150OcDSggVDeyumylECMzsGCeqbElgILdfPh/3rLBZKltExxe/n
	LBOZ+Qrn7U+acACyVq/c3DfWYFWbrPwiLCB8NWqSCwzBtwayO1Hb8AFTD4JJ81EjWlXlY4sb97f
	FeY+VMlnw8In6FYeQrnZWMPRRsqTMxjQUqA/X5Thl/b2cJgtBRZkBZKG7OyGMHxgkupjTWVdzTq
	5I67a6FunJyuCwZb8FaaXYgpo5CFT1bBzDa8BXrTVaTA0YoYTzQ7LC85B6cCepcbUO2IzQvY7we
	KSL5SKgW3Y6ceDkYvXRunx/w7Ye5W/JmdI/4M214j+tcKQ3tX5FkBfCkC24RrSA7pVr4sSmud3l
	dRQpMHO/0Igznt5hTJeAklA1qf76MC76LbCjw8Nf2c+XoHf0eELAgPptzWYte/uihJG7C2riWf9
	bm2qgvZzdJKeUmL90h7wf4wbCIYgYOC16TR5hkDvZPPgOnDQFd/EEQFgIMbJuvQ9ZEUqqjuoccG
	QYjqbJ2tscVIsgUqKDK3bcMymDyB9dO8PZe630IMx/iC37QvbDakKWIKxdZnzb7ERmE/r2PWWYE
	kJOKfe7w3I1UY1MQj8FTtPqyMyHUZbEh74d+/ZooX/Y2OojA0LIRyv3awGr+aBN1kh5ThcBImSJ
	v84rs9lnm5ISVzOLeAf5z8ZnbS3NWbmd2XJw74uMk7UMJa1hxgm1h9N4jQ6s1fy9/GnNBplpkNj
	gN72v4aSiwaeSRvQ==
X-Received: by 2002:a05:6000:310a:b0:4e1:934c:e029 with SMTP id ffacd0b85a97d-4ec1de5bea1mr2425916f8f.30.1797502660830;
        Thu, 17 Dec 2026 02:17:40 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e7f7sm11681823f8f.9.2026.12.17.02.17.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:17:40 -0800 (PST)
Date: Thu, 17 Dec 2026 13:17:36 +0300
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
Subject: Re: [PATCH v4 0/7] PCI: Guard device accesses during reset recovery
Message-ID: <ayO2wGVKedL8oW7a@stanley.mountain>
References: <20261217091617.24097-1-icheng@nvidia.com>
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
In-Reply-To: <20261217091617.24097-1-icheng@nvidia.com>

On Thu, Dec 17, 2026 at 05:16:10PM +0800, Richard Cheng wrote:
> PCI state restoration may proceed even when a device is inaccessible.
> Accessing the device in that state can cause additional errors,
> including Downstream Port Containment (DPC), as observed during
> MSI-X table restoration.
> 
> A PCI device may become inaccessible at any time for various reasons,
> including surprise removal, power failure or DPC. Therefore, checking
> device accessibility is inherently racy and can only be done on a
> best-effort basis.
> 
> Reset and state restoration can fail independently. This series handles
> the case for restoration failure, while leaving the reset part unchanged.
> 
> This patch series guards the restoration of PCI device state with
> accessibility check and propagate the result so callers can decide
> how to handle the situtiation by themselves.
> 
> The series is categorized in the following way:
> 
> Patch 1~2: Report inaccessible device and propagate the result
>            to the caller of restoration operation.
> Patch 3: Pass restoration result to reset_done() and modify
>          the drivers without changing their behavior.
> Patch 4~7: Modify the driver that will affect their original behavior
>            due to inaccessible device.
> 

Part way through reviewing these commits, I realized that maybe the
cover letter explains the motivation and it does...  I guess it's fine.
What's the story with the MSI-X table restoration?  That one mention
that something occured is the only description we have of the bug...

regards,
dan carpenter

