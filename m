Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138349;
	b=Bc17Y9odyX3GzOgUeNnWR+4x6xYitfxjgbvRgspekeKdZZsdTrltxbIHE5pO+orip80k
	 Cz53N8WymXOO0p2G8+4MvpUBtpfhcrWCEDooFEYVMxXNwirmw7txlcbmw5R2eeGbozW2q
	 EEhbHfqGgOqH06P2l9qpuNeu36E6lzrmPFxU4peINdHaZKZ03chAQEqxrEfaLfd9poHHA
	 oObKJFmK0rVt53bI0KL5Z0nhlfqMtTJXqLNu3eRHK/Wu8Ry2EXrl9aSvxupf0XtHQPYhi
	 tTnDoQ7e6v9Yjf8uanzjawIkeBrapLVoxM8k12bp3EIoxb1tHVX25mY/1aXFGW6Kqiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138349;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:MIME-Version:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=A1CtKvSZ+1Gzyz+QVvnTaSstVdEL/D5BubpMRl/GLsk=;
	b=coXarqxbTXM3kuOgedotubUM3jo9MipuPUA3dJsVrlSBUnYuV/NFcHwZETwShmQfAWhm
	 QkT+oUQestDRt4oR4r45XOIt2N/Ft0Xn3rdDUsSoPCTkEedJwM57nLsPpvJs3dXDFuCG+
	 ZOd++uv7f9P6uIftVS9P8hLw0qLCF54jyCTsJteRmCfb0QaNDXU4DW4YuK+7oWCD07nm0
	 k5kx15YrV8GhN2ETz20pTFClGfQLohSnRwaY/fzExUEgmHpjS4FTAUnrsYUKvXkvGlfUY
	 LVr1r1oOHd/OzpPx3fOz2sbjXyG+veBFJSlh4Fdg7xmvMZ0Yd+7nKF0qaMDEI1dCDsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gVFe7GiM;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AAE2606A31A
	for <virtualization@lists.linux.dev>; Tue,  1 Dec 2026 15:19:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AAE2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gVFe7GiM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796138347;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=A1CtKvSZ+1Gzyz+QVvnTaSstVdEL/D5BubpMRl/GLsk=;
	b=gVFe7GiMtzARLZ3TnfedJVRn3VRyq4hbaE2o+sPzQw5Llx9R/sZUooenU1gauoBt9ixiCS
	mSnigDV0ac2qxXxVsSrBpXUR0KmhkqyLGoJIag8y2mO5qRSSJeb/SixfdGXINbhr91wml9
	gqZK6HBqfC76gnIH8+yjhEvOHcmqo1w=
X-MC-Rep: binary re single
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-461-uL9lCzLvMf-AazByT0RTTA-1; Tue, 1 Dec 2026 15:19:05 +0000
X-MC-Unique: uL9lCzLvMf-AazByT0RTTA-1
X-Mimecast-MFC-AGG-ID: uL9lCzLvMf-AazByT0RTTA_1796138343
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4b764ffc014so100548255e9.0
        for <virtualization@lists.linux.dev>; Tue, 01 Dec 2026 07:19:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138343; x=1796743143;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A1CtKvSZ+1Gzyz+QVvnTaSstVdEL/D5BubpMRl/GLsk=;
        b=uqV51pmJeZrBkTR6z8nxK1oG8qqDKpFfpNdvuhbQ6efvjMS+8xHtQSlFPo6XYaTVuO
         LCuJJ9Gfu+uWIoZQJOmLJpNPQw8ol+4Ls+3DCrrwrnO1b9ul1Q0dayQNRDepiylxquEU
         Fl4oPDoOA25CviYIkpHrwKZeYRZ6GAR7fBFMl2Y5LHu623PcAhIWJrEsqYGb4+wvq2pP
         FMQL+Abt+csjRMyZNNyROTJcSYKqx41MsUYWz9ie2Xhm9a/jqXY9KNbo58W2D4xRI4cP
         0drlzAa5XS8caFhMqJAv1bVRpwrYTaKJvEkoGMR5G2Nt0JwF4jLypIDuj4L3WMK1cQqv
         +kYg==
X-Forwarded-Encrypted: i=1; AL+hErExjM/unEIYtliHvZIi9MziHm3AR+TJR55sB/N+oZFnkSCK+C2TgSEqjNknv7ljfgSMNJYSkKYQTa1cn0ylCg==@lists.linux.dev
X-Gm-Message-State: APuU4Z+eI/cUu+SeRDoxIA6ej5j+gKZT+9n6b09I3ourck1cg+KZTzG5
	KYKX4Qr2/lYJ59o0HDW7Tnf/bIIWrwm/RfzqnuQjMjJdPfr1Y9u7FOFQwwMFJ4d2Q+jReK09hzM
	NJ+ZUqBxyvLn+o2f/iwHeKcxSb+0WMxqLBzRDubRvCswEoqlIo2cPNa9WWk0KiCVuVqUq
X-Gm-Gg: AZFdTZfHnkBGlDk75fEzv8vKYjp4d7gn7TrIUaM2NxfKevPZyVAl9sh5ffAGxaSMonL
	rFvPqulYtXG6fuIN1FGXAUCoIKUm36KEroj4G3ZiokRrsEoZLd94qg4tlMzFE5hw2be216U0lTO
	lPMwxzZ/wq0+RCGq0VsVL9HRbbTesRnm0O6eQ5JNSyqA7U9dvcvmZrFNAXRlWoFb2BTCbjgO84z
	LA2TQnOAE8EdTNmLjO01tlJhm9EwMjlnfpmmfN1niFhkeZzlmLXA3byDQTVClLvW8juWHIYmbXS
	PFYywZjlJD5h2fsG766j8Zy3/uQs5B5xSqaNrlfWDiLGRSfUSsqjkZiRdtGatDmkty1IXRzRH3R
	lfoOxD8ddDCNsBw8TgJ+Ae9B0DmvRTwNl1e99mogiGsZLVo1o72xlMUofTJiv8NystAItWDPELq
	5GHJQYylSSxrCmwbrzDs3IIfw9H0NOjfrp
X-Received: by 2002:a05:600c:6749:b0:4bb:8508:7fb3 with SMTP id 5b1f17b1804b1-4bb8881c3b3mr681898515e9.11.1796138343140;
        Tue, 01 Dec 2026 07:19:03 -0800 (PST)
X-Received: by 2002:a05:600c:6749:b0:4bb:8508:7fb3 with SMTP id 5b1f17b1804b1-4bb8881c3b3mr681898225e9.11.1796138342845;
        Tue, 01 Dec 2026 07:19:02 -0800 (PST)
Received: from gmaglion-thinkpadp1gen8.rmtes.csb (cm-93-156-206-67.telecable.es. [93.156.206.67])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf630esm73527823f8f.16.2026.12.01.07.19.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:19:02 -0800 (PST)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v3 2/5] virtiofs: don't abort DAX removemapping on
 allocation failure
From: German Maglione <gmaglione@redhat.com>
To: Miklos Szeredi <mszeredi@redhat.com>
Cc: fuse-devel@lists.linux.dev, virtualization@lists.linux.dev, 
 Li Wang <liwang@kylinos.cn>, German Maglione <gmaglione@redhat.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>
In-Reply-To: <20261201105855.430993-2-mszeredi@redhat.com>
References: <20261201105855.430993-1-mszeredi@redhat.com>
 <20261201105855.430993-2-mszeredi@redhat.com>
Date: Tue, 01 Dec 2026 16:18:57 +0100
Message-Id: <179613833794.1067704.12912022843400389556.b4-review@b4>
X-Mailer: b4 0.16.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Tc7ybxc_LMoTtsglayMuUcXpGd1v0SQaS6GNJzji2cc_1796138343
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

On Tue, 01 Dec 2026 11:58:50 +0100, Miklos Szeredi <mszeredi@redhat.com> wrote:
> dmap_removemapping_list() allocates an array of fuse_removemapping_one
> entries to batch the FUSE_REMOVEMAPPING request, and returns -ENOMEM if
> that fails.
> 
> The batch array is only a convenience: dmap_removemapping_one() already
> sends a single entry entirely from the stack.  Move it above
> dmap_removemapping_list() and use it to remove the ranges one at a time
> when the array cannot be allocated.  That is slower, but it cannot fail
> for lack of memory, and it only happens under memory pressure.
> 
> [...]

Reviewed-by: German Maglione <gmaglione@redhat.com>

-- 
German Maglione <gmaglione@redhat.com>
