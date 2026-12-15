Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332399;
	b=ma8D/cAEey138LPFjYmDckhUUabRiAH1uUfR6LybWYQWd6/R7QWrY5UgQNjiwN8wP8T3
	 gO2OKuYfqYUyUyK1z0ngwbrVbptNcPm1Av8qJY6+jfoZBc639FhaI6Fu1oXgSavLQc1oP
	 FMzUCtFKspiBOHLwWkvdKSG0r/PIunkwIASZ9AUP1+WpHNpazlSmcIRsoAH74FhxyG+v0
	 Qd95OBVyR0cMjJNT2dV1a+lPxVhpQvo5CIgH2JHPFLbGTgi8KE4KPXnSw+EXGIDJJvshu
	 bVoDYuvR7v8HE+i1fwRMkCxRKCfRVxQ7D0Ks0GNUMCL6euZu4eiPuSq2npuMW5FK6Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332399;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=ryHxAporrOjvcfNmsbZkQeVGCu5ZUSx0j692ONZMPnU=;
	b=jGW/Gn9uWiE6vyUSCJqO6mb/aJdN1uuhqmoSjTuopgxIiEKRorUFGdWiN6WnqCnhIugQ
	 RxlTsD2y5X64aP2ZgH/rMZHRBofzVCTCrfi05v9HHc394Zqw78mrLuA0QoIB8l4TEtM2B
	 SoHRJYA7g+DSzvYq709DzEHNKBgkyoyYJeMb7DL1b36wk+z+AcvEEANf+B7LNbqLR15nQ
	 xkR26bpmbL5k/jm+K/0wdclBRK0uGvsdSgIF/gtmy3wNgotHVaoyP2ExDoCHIXwchvT/1
	 1oQrMAa4VvUPyFEx3Gyjgw9LSVWEPPjAwNa3H5wCzj/8bps2qw5zW8Oyqv2bxGckEHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="i/euAYPn";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42565606A321
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 10:59:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42565606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=i/euAYPn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797332398;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ryHxAporrOjvcfNmsbZkQeVGCu5ZUSx0j692ONZMPnU=;
	b=i/euAYPnaX/3zCWyfkuRZ2qXx65pitRb48aqH2EfaN64YCt7Ev7Ac7woNEV/+wkOUo0yd6
	8oEXhmDmA0Mfo3pAM70mSyMTaH8Qu2gxShWU7k3Xv7+0+rprnyPBXMamQIRomBUyrs5n/+
	lwZdUvFeRhV2N4BhddTwxBNn9zuvo5s=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-542-FGH-7FnJM6yVXftOYx7LgA-1; Tue, 15 Dec 2026 10:59:56 +0000
X-MC-Unique: FGH-7FnJM6yVXftOYx7LgA-1
X-Mimecast-MFC-AGG-ID: FGH-7FnJM6yVXftOYx7LgA_1797332395
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-490c1867460so406229f8f.2
        for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 02:59:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332395; x=1797937195;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ryHxAporrOjvcfNmsbZkQeVGCu5ZUSx0j692ONZMPnU=;
        b=B9SgWsKtihP6Noc2MlH02MjpqKfatzvsN0iZuj3p7NgBFx3KoE25aTl0noTjaHIpX0
         ehAs4KXgHd6pE3hnnddXwJD7z8MAISLOU+71gsApV2mH5ASrfKfYe2hR3yRzOlJLPM3O
         IoQDpDf1AvDRQ1wQH2lJoxE6dbm5V7qJ9hIgDFuvECGoQZd87fUUoUJ5NDSj13vwW8Sl
         +q2ytYNrctZZMgPyO5gNhZQQid2bbEdJzhW/wMSXiZuqnSbB7m8t94rXxsLix1BpW3rv
         kXEz2k/bbe6Cv1L1gj4dcMkmK0shhoQ0jOzbfbmdO+uJ4hi90XLvuChy8+d5/W4tLzcd
         Hv/w==
X-Forwarded-Encrypted: i=1; AL+hErHQTl0n5qFo+RgbrYNAUbR/zoENfxTL+wIeLwSDHmUyf6+c33wSwOwVRYnfRiAz0LSvo3IQ4DKCFhsLXVfpvA==@lists.linux.dev
X-Gm-Message-State: AB4q+uG1XL/VODyrPMSGw9gVHeXZckksPOhNDuZRwTUuLKqgscX5n2L9
	cwIL3FvD1D9CQOVvr/RYhdWywutEEuKZeX1/lqo1xuG1ykM8TYyPUcxBti7Thhc3PkOCQz5RLWC
	glS+lGTN9/oVSl7kkR3KMAOmpMuifKtl1djw6EK5AZkJKQemr3nbcsvpKhPMt9uASaKAW
X-Gm-Gg: AZFdTZfbLiGRgZSXDldQppTWovRXFlbNMPrbYkbNcWYzlazqyz328jZVAtzQgrnv+NW
	9Ijo9ERDIpcZT1YGPj+Ih4msSUTPZcSXtf86MQLBUq8t8ZuQBejJZvEd18uIAk/FHEkkg/DmgUI
	sUoMprvqzcvIWNCSDwmD9/fiP0/umh0PGYOri/HzM6SfqwaXAUh8NMrd0L6iI7ErWVXCVniOJ/i
	ilSM0DiD5IuGCzFfarVP03Dl98ELmeYJc3vAfCRk6OG4wnanzEO3076AH41Y4UqeKNwVSF1L7qL
	V5R1epMslygdAtPMbqOkJm8Ih09MLmvh6smThBkcu7hojxZYg18Ro0vc9Wt1D1Eao9unX1/AuOa
	SPjhDIs5sqUnNGYGeSVDllbqKqD8sFVqpizSeSmQJxQ==
X-Received: by 2002:a05:6000:4509:b0:4a6:7781:b064 with SMTP id ffacd0b85a97d-4e923cee11amr2165806f8f.31.1797332394623;
        Tue, 15 Dec 2026 02:59:54 -0800 (PST)
X-Received: by 2002:a05:6000:4509:b0:4a6:7781:b064 with SMTP id ffacd0b85a97d-4e923cee11amr2165757f8f.31.1797332394057;
        Tue, 15 Dec 2026 02:59:54 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e967168002sm2681833f8f.14.2026.12.15.02.59.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:59:53 -0800 (PST)
Date: Tue, 15 Dec 2026 05:59:50 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Amit Shah <amit@kernel.org>, virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] virtio_console: treat the ports as unplugged after a
 failed restore
Message-ID: <20261215055940-mutt-send-email-mst@kernel.org>
References: <2026121512-guiding-reversing-07cc@gregkh>
 <20261215102303.1039-1-zhaimingbing@cmss.chinamobile.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261215102303.1039-1-zhaimingbing@cmss.chinamobile.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: XE-87toaIuFpwBXX_M2sigUHvs2go4Ic-bDn_E8zrkc_1797332395
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Tue, Dec 15, 2026 at 06:23:03PM +0800, Mingbing Zhai wrote:
> The splice check was a fast-path bail for the persistent unplugged
> state; the authoritative gate is under port->outvq_lock in
> __send_to_port().  The truncated subject was my send-side bug, sorry.

I don't understand what this means.
