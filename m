Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758882;
	b=OOsiDtX9OKjLQW674S78MLEtaJ+cYJLijNQd0DFXcrRH/ylpwhce2bDpFM7acoeW1jhT
	 1MvHwy2/ROLbe9VD8fwpYWgortPVw6baaQQ5KNdSfSroSjKko7gYKdf1v2kdUatAsu1Fa
	 h+NIEdh7am/R/LXv/lJWLEmg6juuLHUgOHMTKS2JRrvW9Duzoh+Po0EOcVflLN/+ftd27
	 OnwdxNnjAvnfsdYfdvmyfeKXtjwWwa0GpAnX9dyttLUwIcfdf7/bJdEy3owqlMvuHU/vo
	 ChwMrEX0hfm2WRs/HesszeLn1Bai41gUDy5+ymVGJYtxPYdvJwHotg30hPTI07/KuEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758882;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=C47hdxnvXaZdqgi8WUEBr69duBhnTCT2PaQjs4urCPo=;
	b=iFjAr5tImOGjNy4XMxKMZBm+Y1dLIYCQmQqMEljEUn9Ad2qVmjaqEj/8c5HTSktAfZi4
	 Qx+U6EIoQIxd7LB5poGEF9dIbIndXfeFXRUW4NT/QNCFQvgwG0qwQj3ZEGfgRhxhi1CsV
	 tICpAvrrBgSy3BPKeKKVUIYjnuPkoDBHOXD3SVf1Y2MQ//SMv52S+dhrUKxTVg8amGCJ+
	 IAsHgiCLOKF77SP7S5I1fcU7gb9KRC4otWf/lqTION/Et6FptPvjzjybRKI4iQUP4Bqfh
	 D2B35FXb1dSbvrUPwkSRqMvRL+NBEyLQ+QtGMr800wqbtujIwvLieAukt9Qk0dXzf6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nzoKVu7B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54E20606A31D;
	Tue,  8 Dec 2026 19:41:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nzoKVu7B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE9781F0092B;
	Tue,  8 Dec 2026 19:41:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796758882;
	bh=C47hdxnvXaZdqgi8WUEBr69duBhnTCT2PaQjs4urCPo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=nzoKVu7BtMmvjidae/qKu3jVSlh98Hba1zZ1lR+ZjwMU47Ty0LcmreiqKTLQEo1eI
	 42oltvLuwocYN2BW1gn9kYEaxFf8d8HY+g1rCGUkTFyd56/yOumgzRJXnXaVA2mOIw
	 FDITUIDdA2/FEr8LCNhRhUNGg+L+lI/EwLgvwHHY7Vzwk5Fx0tswdBaGepPdXR9waU
	 /ef9IxixmKP2WnVkqvUXFyhjwUnJ41/xzthNp3jVz3NOuyc1sYsFLVxQQXDS+A9whd
	 LoIdEARNIL4sbK7z8ta4kQJh5B7AHqMhCVkLALRQ7l1lx9ZqD8lJ7gKK0yPIQ4BxJQ
	 jVFoc1s86mQ5g==
Date: Tue, 8 Dec 2026 19:41:17 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: <mhonap@nvidia.com>
Cc: <jgg@ziepe.ca>, <yishaih@nvidia.com>, <sumit.semwal@linaro.org>,
 <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <linux-cxl@vger.kernel.org>
Subject: Re: [PATCH v2 5/9] vfio/pci: Pass the excluded range of
 vfio_pci_core_do_io_rw() as a range
Message-ID: <20261208194117.421d5440@jic23-hlaptop>
In-Reply-To: <20261206123843.1727988-6-mhonap@nvidia.com>
References: <20261206123843.1727988-1-mhonap@nvidia.com>
	<20261206123843.1727988-6-mhonap@nvidia.com>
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

On Sun, 6 Dec 2026 18:08:39 +0530
<mhonap@nvidia.com> wrote:

> From: Manish Honap <mhonap@nvidia.com>
> 
> A BAR of a CXL device can hold the HDM decoder registers as well as
> the MSI-X table, so vfio_pci_core_do_io_rw() will need more than one
> excluded range. Replace x_start and x_end with a struct range, or NULL
> for none.
Unless I'm missing something, without also parsing some indication of
there being potentially more than one range this gets us no where.

I'd combine this with patch 7 that passes a list. Otherwise it creates
churn for very little advantage.

> 
> No functional change.

There must be a blank line between last bit of text and tag blocks.
Not having one breaks the heuristics various tools use to avoid deciding
everything with a colon is a tag.

> Signed-off-by: Manish Honap <mhonap@nvidia.com>


