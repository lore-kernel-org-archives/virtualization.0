Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287198;
	b=iTxVGeruvF8uhjfD6uoHfMqoC3TwMbSuqBVkM/U3x8oibAXFP+bN+UIdocYh7o0qOFSD
	 2krksrOl5DysNDe94J73dJNaxFC1hQGo/6/1dk9fox/6DUKjrDN70O9iMug1bWRA65tfi
	 9btG3oVvL5A/xBEHuybCduD/CJf/z2EWN1IQwzcV+RFqQ/eISTwiO6G0jptCx1hulThmp
	 F3mHHFNsukosKwrjdzESa3568w+aEvNrQneivprFJVgtpifHguKEsgdI5U3XQhSCEUJpe
	 lCXI2VaFPyDi3zbcmOmX+WKTKoKh7GvCWYXYr5t/Rhu7rK44bZCN+GJZ32f/zKcl6Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=NILpHuVBY79S3ng+4hQf/jSUd5VDDgnIxtGEbNjjt/Y=;
	b=UZ76rWatUfChj/Rw8Kw4dZCLj2fONsaIxa98v5wk6tSqDZmI0Wi19IYybOlXW4Sp3tUQ
	 gon5DXhxnrvZqamyDfo5DbWf/S6UfMSc3Ql97H1pulyGJ55eNHvN8f7BWpAHI/G83zNcf
	 mL/HPBXQ6efe0y+C1zJIKQ5AGV32xKMjXs8mqkw97BQvyokNXJRXQ3HTQ1/RmDzKqWs5n
	 XR1Z6Jfy7gNi4mouqzGktKOgfNaVW/NauGGIcVDKtVX81IilE6laMdkEfN2ixywsPVFaH
	 ciDCeZmcTV/vElexcMzikAmKt+shIskt0qO5ceHOhuzhGEzoRpRsvoDT9HqvuXWnECw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XuhEZ3kf;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2497D606A31F
	for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 22:26:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2497D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XuhEZ3kf
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-383ec96a7deso49346eec.1
        for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 14:26:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797287197; x=1797891997; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NILpHuVBY79S3ng+4hQf/jSUd5VDDgnIxtGEbNjjt/Y=;
        b=XuhEZ3kfh4YQaaA6rN4nn2bq1z7mqTvrkFNEkBkeGZ/n/b7EfxpW9sNzWw7ZHST1yk
         DVilUaUzlkSRMIhRzYWdZhIxZpgtZPRYBAkvGD+GHhqcLeNGPYXz7T3g0AL4bmvJX/yD
         zui+dH+JjdQ89BPcrh3fyfR3k8c4+WWa2d+TlvPvhmYe2yiFWeAybCpS41UWk3JQfLTd
         kZyQcmpjzhlCIw7LjeYuYrveAoBGGlpgxsVtUyX/DQ4DD8glF3YHt7Fl0w03FErxPvuD
         TylFVXj4WyaHaaxJTxg2OiDpYKXorYwsIhue/lgC5so5G9cAmVdmfxACVfCxtBw0nVqt
         arDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287197; x=1797891997;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NILpHuVBY79S3ng+4hQf/jSUd5VDDgnIxtGEbNjjt/Y=;
        b=SKgpCzMYvLiV83Ple2kmVTzgJlnFhYeJyjk1nYhjgO0HS0K24Vtzdb3t/4vxn0EQy8
         kX5wOJLIaXbfm2I+ZzVQZC0ylQlK5y+PJvrKViVNVHr7aZh0owYhPrverdkAYjkvIbfj
         CppqbhrJnduKL8jcFSr8qLUsSMFSLjdejjfl27qHcUnvXWSswX2EJ0Ti6liiXSast1+r
         YVaiT85lk3QMrApPpK+FxSw687XUhSs4x4IXarCwhndzVwb5E9NDMR9MfpowA5kLWr8d
         ti35LQX1nVPbcZYklRmDU/kc5VKveYHKi1O0PsfJ7HNtucJafysalTwsZldrWMMgJuSO
         JYow==
X-Forwarded-Encrypted: i=1; AL+hErFqmM4TCsec9cLVtpOlQS9WGNjq1f1wfrn+XG80UtHfeej9S3ykS28xQDJQkxuLaQATFW9FmW9r5bZZhZLIkw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFCU69eS3977NwHpRxnFaHyPe1VDIUMHrdyA/RpXbbrc4Dz61Qz
	Eq+vdUUzLrFeX8SyBgfDJyDZBkFgvmle1Uk/DHGjXNQ4QWyT26p8wNQcuNBndp6ThYlPaRtTyDf
	j+g==
X-Received: from dybsu24.prod.google.com ([2002:a05:7301:6a18:b0:387:16a9:be02])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:2323:b0:36a:31b2:8643
 with SMTP id 5a478bee46e88-38a40b90263mr144730eec.38.1797287196902; Mon, 14
 Dec 2026 14:26:36 -0800 (PST)
Date: Mon, 14 Dec 2026 22:26:34 +0000
In-Reply-To: <20261208191342-mutt-send-email-mst@kernel.org>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261208191342-mutt-send-email-mst@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214222634.2471727-1-elkin@google.com>
Subject: Re: [PATCH] virtio_pci: clear vqs[] on error in vp_find_vqs_{msix,intx}()
From: Elkin Cruz <elkin@google.com>
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>, 
	"=?UTF-8?q?Eugenio=20P=C3=A9rez?=" <eperezma@redhat.com>, Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
	virtualization@lists.linux.dev, llvm@lists.linux.dev, irogers@google.com, 
	linux-kernel@vger.kernel.org, Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

On 2026-12-09, Michael S. Tsirkin wrote:
> If a find vqs call fails, no guarantees are made on the contents
> of the vqs array. Just fix virtio can (which is very new)
> instead of this mess in core, please.

Fair enough, please drop this patch. I will send a fix directly for
virtio_can to clear priv->vqs on virtio_find_vqs() failure instead.

Thanks,
Elkin
