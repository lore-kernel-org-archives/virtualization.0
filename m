Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796119756;
	b=N+qJtcVGvLwnY1TIw72SRiGLM1ScesV6AAxUJDIsvPRfqIQot4XkYb/4mfraDgW8WCe3
	 Njrtb7NzHHBky/RVtkzcKGZfxpXqTQRwXFD3b6QJ0bAu5/1duWBERqs3g2ee7j5UKUR1G
	 XSk2a3mQAAXjE3QdbJS4tq97a1PijhodMEvIze+p77Q834yMPBUs4UTN3ck6bS5HyQ2fQ
	 TvoDE2KGTAvjOt2/8F0kdAoCtJ4Wx+TwO/t6FQHakONRHNLZldRU1txHWojaHt0vpiB/Z
	 SiPCtoluH3JVWp98qGfaFzxmPhhdIVvbTjm751wT6TJr7AgjPL2hpfjICvrLa5LizBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ugbrao26jtWl7edINeM79pvpDuCPfV9cWoiy+GyylB4=;
	b=cu1ivB8vA0zIcCteWVYu4g8i4tsDe8WW2naIkqlxQ5ucEw0VPz9ZE8GU781DqxqjTlsJ
	 sMZIH/HRNly6nDdfbZORGcoRyV5HbP6ILwa465faWUisJZbdcjIHfH8El7O2iN8RrYGNs
	 CVm0NOVxW5RsID2M5PT8TAj6ufgWRyACbkYVI7euIEZs0ZpV24GHmZ2I2EXAbHufdyE0I
	 wD3UiB/5Gz2Fu2ZSW6dE1HFItV3HMFplTTHHwxsgGG6n29ZcSL4f3keCIlmU+5EfvirXI
	 vYLJESMJsBYdh7UxTe9SZNBnygL97xr8UjjhpoFMRCbMRApS2FjpRCAqe0+v2C2AC3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AfeRQ5+z;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 394F0606A320
	for <virtualization@lists.linux.dev>; Tue,  1 Dec 2026 10:09:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 394F0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AfeRQ5+z
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5bbedcdbeso1063255c88.0
        for <virtualization@lists.linux.dev>; Tue, 01 Dec 2026 02:09:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796119754; x=1796724554; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ugbrao26jtWl7edINeM79pvpDuCPfV9cWoiy+GyylB4=;
        b=AfeRQ5+zGLW7BQzVIYrocfQHwtQ/gdXPq9q3w6Uem9gtZXiOxFGJoDUiylN4/zrZQd
         EVzvPhxJj+c4agLthoqPkycNF2jbL/iuaM3VQcOfndG69vKSA9X7GTsIZ7YFUkcmT37s
         wl7WN0SFncaPziz0Xg4H/eWTu1FeQHoG+FQWDjP3oKS7hNEFtMhYtYMuowXu6rW6ygEy
         9AnehCSrJNM/CJYPv0PgT2WFR/HfXoJklRTgxbWnCHiAU4HxkKdPFCanrnflBadpSNpi
         7gbAHXXa+cM57yYEYGhIMabhW7TZXWtu+zqol048sjqfByTeYP9lHduzxzpILoXxs+QR
         mYVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796119754; x=1796724554;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ugbrao26jtWl7edINeM79pvpDuCPfV9cWoiy+GyylB4=;
        b=BWh1BB16Jo/U0mOYVQ94sRC6vNP1kNyqY0tv+N9ZVdDL6zfM7xvhPnTZytaPbEsFbJ
         JDuDMCyBbIoe2ZCYDx/rgBQQnId+JxbP8fuhLyn+GnO2hY5lx3HcEVKLj6k2AFeBPvmC
         Kq5HjE41rPzgEhFJPiNnf/zE6KMVjfmolbTu+uVd7pIvVm+f+2Zz9a/B2kvxC55Q+NyN
         dEYsyUdfBXcepghPa1zK1+n+bT1YiazxcF0yR4TGDl5KbqyTctcUoKCck41su3GfeVa4
         B/2Pii/GIhEdEGOUD3W3BfW1PJoEQD7vuBC7f+/kqp8mkrFyUHbA+vqVDJAkaSWzCO3R
         FRiQ==
X-Forwarded-Encrypted: i=1; AL+hErFuGGQ+WNplqEqMXX9UVAXq7neR7xnf1VWvannrq1jmrRzKSSqq0pwOpGqUwpfrjxgyitoroe+Eya6Q5lXbCQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z9lXb93rT0f6PNbk7GjL7ywD+s/o52IDawqTQs/BrI3hpOcd0bk
	E2Z1jTvwS6YMshqcn5m5gGPmh8v6KSSBWU/FWVmOifek4f6HU0Ijio8/SuYYsVjPvPLKYpze/i0
	FFtMj
X-Gm-Gg: AZFdTZeF9txPIy4zOvNXh981y+tXRBJli1Uo6MZbKXhr5W1jATZnefvMDpcOU5ZaVL9
	QKxS/gUWAqckZE4G3nz6ZQi8Aa45Z9s81T+DNpi4mzbf4aXMWOOg/EpAuDwZ/m+ijER27ijj4zG
	Kam6CCdwmA0gDq1Hi1QyaaC5d3HXKZq/BkTXSM8vy1L8g1pefZ0RN8tWJPOdiWlK7C2EXDKBX8f
	pzmRwB9rxwqhTB1PRwkrgpvqdv/5pA7szUh0IyAAY9OpVsaO4urRdBI0S5e/avZoFDpiZ5HKKjf
	LgsIR9nCME/C0oVThwlXRR7UyFNroKFXgxsogBhXYTn3oVSxpe74F8ADYinmFyrlITE6QJhcELQ
	PPxuXfHHgm3/4H/MnNWlnJPM1k5K/yvDJEWQdy+ts/hSxoCHqD9hnLVqOW8b+GNCCsuocbDDYbm
	fKPIHQ5WCFIFo5q9FIktYXE5wEIi7k+Harj8TbJuGErC8Cr0ppUNmDVvyT6cjGgm5qcxrVFPwoW
	KYAn0Vkzj3MFmCVDIgLycUPM4OtWIZ7u5sQ8X5s4/0YTypunUgOx9kJW3dZ9JG5gDkGbDUE5tpJ
	3bMHrbVEoPS/p5fjW+fer9RwnsngyNWTVNKkA68+/DFLDUBkvQ==
X-Received: by 2002:a05:7022:171c:b0:1b3:af3a:e793 with SMTP id a92af1059eb24-1b556590ba4mr31622283c88.0.1796119753749;
        Tue, 01 Dec 2026 02:09:13 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5568592adsm81673289c88.15.2026.12.01.02.09.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 02:09:12 -0800 (PST)
Date: Tue, 1 Dec 2026 15:39:10 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Peng Fan <peng.fan@linux.dev>, Viresh Kumar <vireshk@kernel.org>,
	Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
	virtualization@lists.linux.dev, Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH] gpio: virtio: simplify with cleanup API
Message-ID: <aw6cxn2LWk3VG-7Q@vireshk-B250M-D3H>
References: <20261201-gpio-virtio-v1-1-3038754e9b26@nxp.com>
 <aw59ALssPmsvA4Wq@vireshk-B250M-D3H>
 <riyteksicitaadtm2a7y6t6vttb3bn4hntybc5pnvv4p7lw2fi@6duz2m7xhjgp>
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
In-Reply-To: <riyteksicitaadtm2a7y6t6vttb3bn4hntybc5pnvv4p7lw2fi@6duz2m7xhjgp>

On 01-12-26, 10:50, Bartosz Golaszewski wrote:
> On Tue, Dec 01, 2026 at 01:23:36PM +0530, Viresh Kumar wrote:
> > On 01-12-26, 13:21, Peng Fan wrote:
> > > From: Peng Fan <peng.fan@nxp.com>
> > > 
> > > Use the scope-based cleanup API to replace the manual lock/unlock pairs
> > > and the goto-based error paths:
> > > 
> > >  - _virtio_gpio_req(): guard(mutex) holds the per-line lock over the
> > >    whole function and scoped_guard(mutex) covers the virtqueue add/kick
> > >    section, so the error paths can return directly instead of jumping
> > >    to an unlock label.
> > >  - virtio_gpio_irq_enable()/virtio_gpio_irq_disable(): scoped_guard()
> > >    around the disabled/masked/queue_pending updates.
> > >  - virtio_gpio_irq_mask()/virtio_gpio_irq_unmask() and ignore_irq():
> > >    guard(raw_spinlock) with direct returns, dropping the 'ignore'
> > >    variable and the unlock label.
> > >  - virtio_gpio_irq_bus_sync_unlock(): scoped_guard() with the
> > >    raw_spinlock_irqsave class.
> > > 
> > > No functional changes.
> > > 
> > > Signed-off-by: Peng Fan <peng.fan@nxp.com>
> > > ---
> > 
> > Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
> >
> 
> Hi Viresh, please try to drop unneeded context from your replies,
> there's really no need to quite the entire patch.

Sure Bartosz.

I normally drop the extra stuff for longer patches and reply below SOB, but
for shorter patches I reply at the end :)

This one could have been dropped though.

-- 
viresh
