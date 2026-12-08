Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758110;
	b=S6f80YQZon8Q2l8Sf3Ba6FIJKIk8ZGtN46h4PsrTOp/H3IQOavax5SFY485cEATRYS8i
	 8INfZ8i+rJkXRqTyXu6aScLovtJDwtoY2uX1G645OnFTnv+o6mcO0IgDqg0hZ3pUgJmCp
	 sVlJ7gkItEEGhzVk8b846SMo9R8sjzv2UhbUyE70As9FG7drpdIMnW51W17WQ+P3sTCme
	 YExwrXrKEfUcVx+aw2DW8LPCXS/wpGn0Bl+64FBVmSWQX5W4kRmiY/GNztQeYGGD1vuHU
	 /+RuKdaPUbw2ZdzHrCkdjw1dZC54mLZJEeRbd4uriewtPmiTI1YrEQsBdbcE7wsl73A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758110;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=X8BwFJk27hXy0sAAIH0G8vbK6vTw84XC1JAV8+zgKqM=;
	b=rHfESKsJ6AD5XyCUq5ikG/+aaUtBgbbHcovlbmea7/wL70by1iyULly6oxUs4AFYo1GJ
	 P3Z5+t+29CxDNmTxumiwkErhx52U5QZ+2MTeA3LR9g+aVwGQSxm0uboEGJ8Cb1EB5qANH
	 +jdunS7wk25hXSSRNHhjjl18sSO+dPepld+omiu8PmmT/C6bdtwkuZwmyp85fmICgoVLq
	 FM8UuVNovR6AbYOgshtxsCcCOQ6d6qqMPCrCds+rQtjS9YJLrQ38tGkVMQp5piU/NxDDf
	 elhNZHYSYB7IwoXiHU1YIETp6RCwc6JS2245stqoQPbZ46TnRglSZO7w3VsqYKWZkFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JohgtprA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B406606A31D;
	Tue,  8 Dec 2026 19:28:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JohgtprA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CCEE1F0092B;
	Tue,  8 Dec 2026 19:28:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796758109;
	bh=X8BwFJk27hXy0sAAIH0G8vbK6vTw84XC1JAV8+zgKqM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=JohgtprAst0u8Zv4niN2QA5hHcmlc24cT6tHEUXzj0XS94gK3K9LJ1yLTh6MN/GoQ
	 2U7+eo9sHxmRjToCGCNmAtwrl/9WunYqCHKw3DcE7VoqAwqevx3CuSu9pNpZQAwHs2
	 WGcrZ0tRcvOK26AeMB1gsZcObz4tLRhkN0zRjXGDVJX261U1pSa/Xsl4uA13bsUGPn
	 RrSgcFmzV2pJIzUapjOpCi8GU81wcsX1BiOh3tA3BcuwQBJWX2wAgssE5xUh0y+AL+
	 nR0sl7SM0yElu7ORH/lPGwfMhMOY6Cpk2u15w3k1ycRO0qwckBvm45lwSwMa9TwkQw
	 ksidBW9XoK++A==
Date: Tue, 8 Dec 2026 19:28:25 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: <mhonap@nvidia.com>
Cc: <jgg@ziepe.ca>, <yishaih@nvidia.com>, <sumit.semwal@linaro.org>,
 <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <linux-cxl@vger.kernel.org>
Subject: Re: [PATCH v2 2/9] vfio/pci: Destroy the mutexes when
 vfio_pci_core_init_dev() fails
Message-ID: <20261208192825.443ecdb4@jic23-hlaptop>
In-Reply-To: <20261206123843.1727988-3-mhonap@nvidia.com>
References: <20261206123843.1727988-1-mhonap@nvidia.com>
	<20261206123843.1727988-3-mhonap@nvidia.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 6 Dec 2026 18:08:36 +0530
<mhonap@nvidia.com> wrote:

> From: Manish Honap <mhonap@nvidia.com>
> 
> vfio_pci_core_init_dev() returns the error of pcim_p2pdma_init() after
> it has initialized igate and ioeventfds_lock. vfio_init_device() does
> not call .release when .init fails, so the two mutexes are never
> destroyed.
> 
> Destroy them before returning the error.
> 
> Fixes: 35c3503908d3 ("vfio/pci: Enable peer-to-peer DMA transactions by default")

As with previous, to me not a fix given only helps with very
specific type of debugging.

With the tag dropped,

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>


> Signed-off-by: Manish Honap <mhonap@nvidia.com>
> ---
>  drivers/vfio/pci/vfio_pci_core.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci_core.c
> index fcbb2da860e2..92887de0c83c 100644
> --- a/drivers/vfio/pci/vfio_pci_core.c
> +++ b/drivers/vfio/pci/vfio_pci_core.c
> @@ -2181,12 +2181,17 @@ int vfio_pci_core_init_dev(struct vfio_device *core_vdev)
>  	INIT_LIST_HEAD(&vdev->sriov_pfs_item);
>  	ret = pcim_p2pdma_init(vdev->pdev);
>  	if (ret && ret != -EOPNOTSUPP)
> -		return ret;
> +		goto err_destroy;
>  	INIT_LIST_HEAD(&vdev->dmabufs);
>  	init_rwsem(&vdev->memory_lock);
>  	xa_init(&vdev->ctx);
>  
>  	return 0;
> +
> +err_destroy:
> +	mutex_destroy(&vdev->ioeventfds_lock);
> +	mutex_destroy(&vdev->igate);
> +	return ret;
>  }
>  EXPORT_SYMBOL_GPL(vfio_pci_core_init_dev);
>  

