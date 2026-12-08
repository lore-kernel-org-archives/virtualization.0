Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768771;
	b=J58mJzKMMZ+rQgpOB/6SggZ0RIY6XAPXisF4P2QAHEnINtOZ66Ml5SmBeVMvA3q8VE4T
	 TP3kE6FLSe4eXmsCqXNmjGVyC3SDlRapbe9yUG2gkMXQ9l9FjF5R9dLuTSXuYlcEm8CFT
	 bkLdTc73mtjNwMxvmEGGWPJZEmLvwOX8gpGMxEHybXK4Nq+YS/OsfofR+iNclicf4GawB
	 OxGVnjzXeSkxotOM6j0CP9fp5lk406T6vYeXgQUvITipdZ9mpTMVFct7+ODw+rYUfFsZe
	 uNLR0mmisgsVOCyTrgCG+U9GUJ65Om8OBaaFB+CL8+zLEZTSIIEnA6vvJYy2oyJ9IiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=NSqVwvPh7bJxDgENvjFcO9KEDd2gF/GHUyEKbB1yfwQ=;
	b=Q61VsAVCpVBvaps0pYDcUpFlMfQpoa5lP5NMXE8L5G0zBAvqUJaB47RBCUtT0vA2teGs
	 0+XgUhq+n2Ls9KOHpT4lCQM7hU0/IP2fzFCUmPFM0acNL3yfrOOZXCwr50jGUIl42Ic1F
	 we1OojiBuZwE8C8hhtfDsIjhxb3o/+Rgc0FwlO0Xf8ZRXvSjWPDl343JBcga2L2rMn11m
	 W/jOVO7CwU9RxcijWCBg/i1ROlV1HUkFD8NWnmqcVcyUCd0ClcSwcsfSBe2dUzqrlnz3L
	 XCVIssEuj+uUwkm13B3KpCShq8klBNb/TOpHNvT9l+5I+E3ICOgiKhWd+MzuU5ZoZhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=nQz7bLBj;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42B8A606A32D
	for <virtualization@lists.linux.dev>; Tue,  8 Dec 2026 22:26:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42B8A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=nQz7bLBj
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso379202eec.0
        for <virtualization@lists.linux.dev>; Tue, 08 Dec 2026 14:26:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796768770; x=1797373570; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NSqVwvPh7bJxDgENvjFcO9KEDd2gF/GHUyEKbB1yfwQ=;
        b=nQz7bLBjnTMjv2LsZJdvsjoyw6iCutu6bwqYmya6cGC0m1yq9eIDhIBQZsTHqd6Crd
         Gfx51zYlBfT/EdHRImoPTG8YwTzCLn70D0+D74tDuSAhwH7HEDLVsKzG0zw1vR5CPHVL
         LezAaOLr2tv/OQSpHVX2rfKIWtWu+aW2GJjWgUU/trH8iE4QCycCWzR1iPv+GYcUXMCT
         TxS2neC1eL9wqJcOcSGCPd/bU9ZKR205Sv9zUyj5Pp+gdfpmTI3iHk2vnyXitpHnpM/2
         LAu1/HeaneItxVJWCMZgHnkIN+6IXs2oXcniFda5+qzUDXvqgd0fMzTKSuJuVHOFskAN
         X5dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796768770; x=1797373570;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NSqVwvPh7bJxDgENvjFcO9KEDd2gF/GHUyEKbB1yfwQ=;
        b=EbCnYuC98z7UlXn0wUvTAbZCXPYWXmivhCuDOJIsFoo1n0rQ5u4febWt/ObeF6VbcJ
         SMq/jCvFg/x1jKh6zUFQrweJcCkHO9neW6n7b77RRs8IvceI1TEAuIUop0NHBrgRCtfX
         dcluRIC+9EDF5NO/iJHIyArWB4lQeEaocDKIoGJfRE4iVGJcNtekthC4h1M/f24bEfq2
         o9oErZYXyFyRQgZy/wWuBM3moLctJ0l+Vk2f3O4m7a2OQdIxAJwXvuoYDykypb5QzUxd
         6x1QCqpIPfXh40pj/2gZQtI1eg0SgmDPvSz4C9Zoq5lZLZYFN4Qr/djrwPkBQDUBbgtx
         uQpg==
X-Forwarded-Encrypted: i=1; AL+hErHk5ISHwmqWlpCisYBd8sFmnEbTaUuj74/f7KUUhnp0gMFUsWqX6BTteE4bn4APXNagaOjrj2iDt5lM2s4w1w==@lists.linux.dev
X-Gm-Message-State: AB4q+uFzT2KWH30SZ+U4tkRE7zqAs13VmbUCbETpjiS+jYyWAJK08n/Y
	0FbTWYS7XOHvID4HR5Mdg/Nqp60IkMxcITHotQ+ZkS3KJtAMHCaAluX5PHJu9uP8Xt4=
X-Gm-Gg: AZFdTZfUBg22w1jRYboPlZI14FHWaGY7sDw9P6vMABixADM5/rjaNLvT4hhH1UPyYV/
	pBw/whsOPIWrYRCZtsERf1jiSqFWRhxMLoy1HLMwehnEg3BuqlILjoq2EfPphnky7qpVJEfjAZ7
	ia/T174xFqs1CeHOBT6cc5RPCdtdxC0X1ZPhJn0qN+eoXriBrE2BJaflmjIh+IsrCRyx/oQ2ww6
	yih7IFTFqXpm8YQxIMsMtAkurCF885gBInaanhq45qJSjw5tFq9Ru3R8roi6cZeR561AoTsv1Rf
	wwdKXvLP1CCWUURMVQSlVzrCxKB2Z+duVG7Af68sERYAYw1TR3PNqpx+E6qXcKqbjR7gjTXU7Wj
	hEcKykeZU6hYs1lkaExb2luUfvCJG1NzoGItmiAhRDMZ3J0y/7P/M0RpWa+gNPlSWmQyDYrrnPF
	F5wDCwYz+vmk25oIp9gj7GFu/S9trQWwlQfui9IEauNACGoIiviQD/Ru6I4FT+7LoVMS8wSkMq8
	klzVhljiSS+t1jvLSknqeSmBvJIM30ZGsriOI9ieg+2V9gMW1aVWAOsSBVzGYSFVqz6u3dQ+e47
	kZqjTwOrD7dyoJhquwWF8Q1h3qE6p4vwc2t4XZJ+pOmCpYYAWwAAlwK7P3/1IkTlCcw5rLBcSyy
	m6lvwXC1VsG+5xLhbEae4+2fUvI2n4AjKdbb1m9ZTK5F0I+r+
X-Received: by 2002:a05:7300:7315:b0:387:27c3:7fae with SMTP id 5a478bee46e88-389bc5c2742mr1012611eec.30.1796768770312;
        Tue, 08 Dec 2026 14:26:10 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befdf9b1sm1122194eec.27.2026.12.08.14.26.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 14:26:09 -0800 (PST)
Message-ID: <3836909c-e1fa-4e30-a684-96d93acc4951@kernel.dk>
Date: Tue, 8 Dec 2026 15:26:09 -0700
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] vhost-net: honor IOCB_NOWAIT for IOTLB message reads
To: sashiko-reviews@lists.linux.dev
Cc: kvm@vger.kernel.org, virtualization@lists.linux.dev,
 "Michael S. Tsirkin" <mst@redhat.com>, Eugenio Perez <eperezma@redhat.com>
References: <20261207-nowait-vhost-v1-0-229d49a6e670@kernel.dk>
 <20261207-nowait-vhost-v1-1-229d49a6e670@kernel.dk>
 <sashiko-outbox-257514@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <sashiko-outbox-257514@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Does setting FMODE_NOWAIT unconditionally break non-blocking writes in
> vhost_net_chr_write_iter()?

Looks correct, poll side of that is an existing problem, not one
introduced by this patch. vhost_chr_poll() never flags EPOLLOUT,
so without FMODE_NOWAIT io_uring only attempts the write once poll says
it's writeable. As any poll user would... On a current kernel, any such
write of an iotlb message to vhost-net or vhost-sock would never
complete.

Will add a prep patch that  has vhost_chr_poll() always report EPOLLOUT,
as a write never waits for a condition. That fixes the above on its own,
and is a standalone fix.

Then pass the nonblocking status for writes and reads.

-- 
Jens Axboe
