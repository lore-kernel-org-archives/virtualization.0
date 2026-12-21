Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864519;
	b=4/D6hF/hPRJ1s45eYZ1L8GA35i72HrrVbUV0pZgNzMB2+HflV/nq0I3RkZB9TVdR0/hj
	 2pYV9Kwz+gFz5EZeuKZY4iXCedVnI9m6hYpf4uxDFhiizkb3Ds3fBjYrdok0j3ddwCm9G
	 SptdmadrNwdJGUaOmyiHyOHxPAywMYYw/D+5SxOsziBi88u2J9hzOv2dM+izS5JcZf3B2
	 UIFlesVG6E3V/Lufq3tj3KbS9058g/yz62R9TZ7OIv/35sllDkHO2Qd37Y0SpCiXDE67H
	 TeOJbraalLhyDE3TOYl2vALDi1KhsvPfUgzl/ZFDFF+TMtMUjxKjV2IdELxbaf7Eutw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=/6BiWaNrevRMrYGJFtyiQK+U5gmvWkDt4NEJqmtZ9cs=;
	b=0MgANeUNitN4juoSHRDjx5XSSxPwI+xzYj8dX13VlMeGjHL+HdD+1bYw2lR5UEzxXTLp
	 RlbCfVo/w4muDIAzlergAhGVMyCk+p+LTEXA/ccMbaK4D7+xV+obIT7lEEgpdCndF3LWq
	 U+qUav1iRLJFpZbLqLrdksg9WEStzz4UOCZ+elZ0Rw+s84sG2/A0n2aAA/eye9Xg7heKe
	 rmEKmoswxI2NHy+Ny9VY6zBQTS5WK2rw8iGL3RlxTdfgTJm31/+5YwXWQe3AuB9FPXoBe
	 7zg30CaMO8YR9/YHPGC6tmdeWoIsSa+OPnSmV9//oziDssAUfvyzsjYtT3v7ISYTLtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=CBn27GD1;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A983606A339
	for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 14:48:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A983606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=CBn27GD1
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdc862b885so6121415e9.2
        for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 06:48:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797864518; x=1798469318; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/6BiWaNrevRMrYGJFtyiQK+U5gmvWkDt4NEJqmtZ9cs=;
        b=CBn27GD1zzMu9lB9No8XbOn+Shwpj65XaE3X0NvHHlzW5hNlXINjQuNa3M9ph+s+tT
         jkCYXgbEp9zIGuaD2lOj9r3kdXzLvmCDGEz5jWmBJRiAjOGRq9OI746hTcJ5Afw1JkPI
         7lPA6NHmumcUVeopke4wVFU/WgwH3QCYPh/EU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864518; x=1798469318;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/6BiWaNrevRMrYGJFtyiQK+U5gmvWkDt4NEJqmtZ9cs=;
        b=0dJwVp7qbr6r2ov5W1q7vVI0MNLbASvsTodqeSIiNUZqTJswQqnt8u8sc3lBUfLowl
         snaeGSSJejG9wLss4qWHEBKXmefJBpI1F+AhOlD5xZHFf4W2GSS2Rqnvgz1s/Xv2whrZ
         g9WfNWDBSgIHzn0XBvzyUglcif7VZIzEPROc6nvecaN6zBpwX3NFeI6KEDZ1lvMXVB2v
         NuBQM+NEyz77moDVuXh6ijzxMhe56ALQiojAEfhdDqFgp7MxGXA8ok3lWdElsAvAlYXC
         f9BwXUJeqFL76YCZevDc0qGb6mYy4hdWjFGAoku+P2k8ORQBe0rKHgMSjH9weh8bG5Ii
         b9Lg==
X-Forwarded-Encrypted: i=1; AL+hErF138E1xrw+yh5MBScdoyJNdj0Fb4+5U8Pamyq0xepTeLmiRRy4ZBDSWE6LxclOii5gJ34au8tQLs6uKPoTaA==@lists.linux.dev
X-Gm-Message-State: AB4q+uE139IUCx3VdCUvhrFf/KxNhRklzzFR5UbRAuOMTRLZEzksCcBi
	oJ+b3RDBeu5EAKPEP1laZALdhB3sGrAiXN8D7nLM2f1/HztM0ikt2FmjaLzvyLMGKrQ=
X-Gm-Gg: AZFdTZe8d/s8sUAQuOchh0b1fQKLGe/4MJdV32KFSO8i/gqOuMh42dx/z1M4RrGxchA
	pmO/j5PaBSmztN+WyDV8E6YrxAIEmvDmzanU+84wSPCJUY9RVDqTbj5uekccg4rI6m5ubLeJ0jn
	I+3RJeQLEYRC+jwRZkJmqG8tFLFYNeMUJCQBbHwjozaUXT4lMAqaRyHoMuxhl6QG9kOZuaqc1D6
	knDR0YRVlLlFuoNE6OoZr1XU+jrVky/uieLwcVKyhN3cHYTr4z/Z3QLrqsGniorIKfPPiJzpLwR
	SoXRXbeCiSHKhjDUXw7lmzX3Z2EUbAR8qMoD4k9Us5iJRYx2cHBOiEtMXq74WY/KzEzezHwtNR/
	VyB7rpVDf+Tlx85ZTbUpJ66rHFsbIy8amoAUiFOVpFQBPtmLV66ll+tTaGWYtiK4qMVRFuHDEm2
	glUGYnEYU7Yq4K5pqee8EFRWLgJjZU4ZabrxUJGWZ+WNxLk7RN0wt4eue/blhz92yTJanQbSsm9
	kfm77ZCm4Kx2qw7h2jOZoom9z1I2sKCcK0dNwGHfgTmDjIypcbeORHNxABE2va5D3d1GZyDHv18
	eeIfocGySUcq4MEGFg6aLtAERl68kR4x7Oj6qGG8LxtyuiY6eLjkjl8S0EB+vYTfHDz7zOMtiYa
	rYYNqhujuPNihlGo6pABZSd9ayZzJ9giKDmMRX/B+bDDgI6tWHO9C4GjTRBQhvo9ZE/cc6jTC/z
	e2n4kVsaCblVEDX+jValUw+dBA+HpDzXf8c2OsUGO4o95YbS8/49OQstTNRNWpEP9Q1E59BrZFI
	zCuwOFjUx68fT16G6LfP+yt/LmfEZM=
X-Received: by 2002:a05:600c:8716:b0:4bd:8449:7903 with SMTP id 5b1f17b1804b1-4bdb256b3b7mr115031125e9.28.1797864517875;
        Mon, 21 Dec 2026 06:48:37 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda363559csm173220215e9.0.2026.12.21.06.48.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:48:35 -0800 (PST)
Date: Mon, 21 Dec 2026 14:48:32 +0000
From: Chris Down <chris@chrisdown.name>
To: Li Wang <liwang@kylinos.cn>
Cc: Miklos Szeredi <miklos@szeredi.hu>,
	German Maglione <gmaglione@redhat.com>,
	Vivek Goyal <vgoyal@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	fuse-devel@lists.linux.dev, virtualization@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: Re: [PATCH] virtiofs: don't allocate with __GFP_NOFAIL when reclaim
 sends a FORGET
Message-ID: <ayk8QPrCeYOV1PZn@chrisdown.name>
References: <1a943c2043cb8298f7394e2cec553f994bad8d70.1797414657.git.chris@chrisdown.name>
 <cb126765-2281-4cbe-ae21-9724f9f546d2@kylinos.cn>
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
In-Reply-To: <cb126765-2281-4cbe-ae21-9724f9f546d2@kylinos.cn>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Li,

Thanks for the review!

Li Wang writes:
>The worker allocates all virtio_fs_forget structures from deferred_forgets
>up front before sending them. For the test case mentioned in the patch, that
>could mean allocating up to 200,000 virtio_fs_forget entries at once.
>Under memory pressure, the worker could end up waiting for a long time.
>Instead, we could allocate and submit one at a time, since the existing
>logic already handles retrying when the vring is full via the completion
>callback.

Agreed, that's better. I'll do that in v2.

>During unmount, virtio_fs_conn_destroy() sets connected to false on the
>hiprio queue before calling virtio_fs_drain_all_queues(). The drain waits
>on in_flight requests, while the worker would still try to allocate all
>those FORGETs that are going to be dropped anyway. Under low memory,
>unmount could end up stalling unnecessarily while waiting for allocations.

Yep, good point. I'll make the worker free the links without allocating
anything once the queue is disconnected.

>Inserting new forgets at the head of the list reverses the order
>compared to eviction; preserving the eviction order might be better.

Will do :-)

Thanks!

Chris
