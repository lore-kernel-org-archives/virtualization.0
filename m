Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118664;
	b=ZKaKtyNly6HFEPxc6buAecNYV/OMgd4Lm4+lgxy/zwZ3/atq7ttaSQyF+d7uGlbc59n9
	 ku11s3kpMIFhRNeYxMNgXKSOCrVETU617TKtSfRHRmEucj/hV53T4I0hLqV+3GNdar3Yf
	 vUGF7Wk7AdLYIIxlONGFFfVPEgOnASw/Ik8KD8XA5zptcD5Ebt2CT50KB+zJ5YKlVQee4
	 2i37aIpQ8Xg5o+B3rr4N/IXGRH3xNblVZtRTo4M6pdxiOGcYvUryI5RgtNHTBpPzmYBGs
	 agk2HuzJJLmuBg6rFyDIVAykwE09PkKZhPqYZ+E5YI3FkbCrwtt0aDLauFqAx29hgaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118664;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=h5kBrYMJNxR9HvTxTsm/YJWwZUI98+cwiNUcrQhqcjk=;
	b=LC7QAs25WKKyOA/eEulWOZqZGsF4VpgJ4wM5t+iVn4raN2zCvwR7qTXRtnnPpLxVaBcX
	 /8wR8TYJE7mSGi/g40k7I9ipnkbuttYy81nfSZ9dciaAWeSUOe21GQ1u6Oi9qTY3D3HXo
	 a3+late3569RFTleco8lg8sXBtKkaD245x7a8W+gcSS2bvSIHjgC23KNNu1Ko2kIodXZJ
	 2GnK9dX2gN4cuLYxvZ/2wQccnE4yGizHEYdIj4dJPjAf3u0O8wFaFNbAM78BoSsveCsyz
	 n/PMVCyrsm8TAWsg7Mhe3+x7UNAqyHwAEuo4y9an6gnFlmOfavHHyhH0kF01ucuIeFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SG4q0O9+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id CE24A606A338;
	Tue,  1 Dec 2026 09:51:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SG4q0O9+
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id AB5211F00893;
	Tue,  1 Dec 2026 09:51:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796118664;
	bh=h5kBrYMJNxR9HvTxTsm/YJWwZUI98+cwiNUcrQhqcjk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SG4q0O9+k+KeHxfmBZh2wyYJHeOR4kjAWqisXm1o39uVzbvSH3uPAYbdFU8Apme/4
	 y3Dh7iM2Alor7+JSqAiOgp6fsUIIpWEB6fLs29MUxwZGws5RkIwJrXBm1rjR7QWBjV
	 wFp05fYIP7UjFJE6C2WMTeWG6S8qWvD+iTpp7Oe7TZzNS1GNDsZfvuCE1M+qmu9oHy
	 VuibphU95Aj9oRapNJsJlgSDbpGJaqqMWEQ+/Wzgq0QbfuThSzOoJVYmhDmO9jXW19
	 9T6wnfKWV7QGvXiyVa/cZUFxUEMGSomoMKP2tgB8n6ZaHNRlvWQ4p9E3KhI2KFIcAj
	 g6K4hoz4Sw2/w==
Date: Tue, 1 Dec 2026 10:50:56 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Viresh Kumar <viresh.kumar@linaro.org>
Cc: Peng Fan <peng.fan@linux.dev>, Viresh Kumar <vireshk@kernel.org>, 
	Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org, virtualization@lists.linux.dev, 
	Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH] gpio: virtio: simplify with cleanup API
Message-ID: <riyteksicitaadtm2a7y6t6vttb3bn4hntybc5pnvv4p7lw2fi@6duz2m7xhjgp>
References: <20261201-gpio-virtio-v1-1-3038754e9b26@nxp.com>
 <aw59ALssPmsvA4Wq@vireshk-B250M-D3H>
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
In-Reply-To: <aw59ALssPmsvA4Wq@vireshk-B250M-D3H>

On Tue, Dec 01, 2026 at 01:23:36PM +0530, Viresh Kumar wrote:
> On 01-12-26, 13:21, Peng Fan wrote:
> > From: Peng Fan <peng.fan@nxp.com>
> > 
> > Use the scope-based cleanup API to replace the manual lock/unlock pairs
> > and the goto-based error paths:
> > 
> >  - _virtio_gpio_req(): guard(mutex) holds the per-line lock over the
> >    whole function and scoped_guard(mutex) covers the virtqueue add/kick
> >    section, so the error paths can return directly instead of jumping
> >    to an unlock label.
> >  - virtio_gpio_irq_enable()/virtio_gpio_irq_disable(): scoped_guard()
> >    around the disabled/masked/queue_pending updates.
> >  - virtio_gpio_irq_mask()/virtio_gpio_irq_unmask() and ignore_irq():
> >    guard(raw_spinlock) with direct returns, dropping the 'ignore'
> >    variable and the unlock label.
> >  - virtio_gpio_irq_bus_sync_unlock(): scoped_guard() with the
> >    raw_spinlock_irqsave class.
> > 
> > No functional changes.
> > 
> > Signed-off-by: Peng Fan <peng.fan@nxp.com>
> > ---
> 
> Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
>

Hi Viresh, please try to drop unneeded context from your replies,
there's really no need to quite the entire patch.

Thanks,
Bartosz
