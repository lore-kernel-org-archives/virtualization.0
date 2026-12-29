Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798553460;
	b=Cpk3B1Vha21b4MJzrcO5SIITQAKfjColPWQTb3fF7ITbJ+1CafkvkiPARFzZiugzcVf4
	 JaSKJ0tKb1Fm5q/G1YnieSVOHMN/fnOR1zAdhBAouwSHHT34LZHVlmoWGS3eA9LY9zOqd
	 /V/jRLNn2ZgGswHA+g13mONFrIPsMmaobVtN3tt5XJ0CqsLZ/Pj+bNKiymHEv+CuYWYOe
	 nX5c0aplGlM20vYfRtPf+8JAXKyQ1ASEslVmD1b/i3GGK2tqSqBNw3fqQv42vseKIz+Ke
	 /CJM6aShax1SOzg9VRauzi1fUaCEuJMpKGucqOc+ddZsYU73FazJwgr6Swllr389MxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553460;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=DFh9xeoc+LUzdGuYDlrPbcR71GRr/yNTL5u4+l+9l5k=;
	b=bTpI14UNy9GmHU51xS+sy2o8jufpHqzorx9HWjbueySsW7CgbLAqapx8fjjAa0L8/vqV
	 66ZAJ1ji9/TAiP+ERIsvOjOlMjryCIHc5GJVxWbp6U6igE3DhBCkmi6Ah7oArFxjwzbTS
	 o37s0WtdPauu2SKAILwWyAUXcUd76L91EH9uzN/r7mE+tNuODH6lVZXFaB25aqpzXjrOB
	 rAP7FhzQHHt/a2uCLOOavUF0KLgQLXZYlDQSGd6yjXFDW9Xb1jUb1K0FPb+ZehpYn780q
	 /djJNKpSKaunKfbUR1aKoXBjjvC9wWvwcLls95sNP5Jy0TMoKf/mZU3x48gcQUTp/dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=leGBzO5Y;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E37B3606A31F
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 14:10:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E37B3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=leGBzO5Y
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso41720865e9.1
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 06:10:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798553458; x=1799158258; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DFh9xeoc+LUzdGuYDlrPbcR71GRr/yNTL5u4+l+9l5k=;
        b=leGBzO5YMYHegAHP5eAy+2f60K4M9DZyBb759TzEeae6IWSJQ4y10XjHS8F46PikAO
         AVgwGn2ZCJSyTDBIRe0RYet8cob90nQh6LXgV09rqMtDyOYaaycUu/3qQwaYiHWbixAX
         4Ir9WmfG5WyiS6kHah5B3II5L4qnrbjKoxjQ4q38RvblbDNIV3bKoMyBeOVnks84eOo7
         Su7uewS1Nods4olC1axmMCAcNvPTr3p/llykAnXeO2uMtB7HL0aXPlK3kLWt12UlxNU8
         06EbfZvoB1W9hMs/HIshNb9/sx0Pw98bx+YrKG27xI9IvIKXe3uLZCX/3QmX5Gj7W3H5
         oTIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798553458; x=1799158258;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DFh9xeoc+LUzdGuYDlrPbcR71GRr/yNTL5u4+l+9l5k=;
        b=L8QGp9Rg5e0+CLgix0cNqH9miP3HQIdiu04MCFMa7b96rYxJGGWhiqN+8LTRMNe+B4
         72NFMUTqnPjFAGXkvAILtBigAc6FuoS8bqSAKuVgogDVWNhoWWZCfybsO9dzXNQYRUm1
         P6z1xK6hQu7Peiw0Q7Nadesv4Qy8E6PiFJVRoDAiVfVQFpxEU781t77/L4AlX1vOFGVU
         ox930/SuE+JM5BOc9prE/IZONChNQIH+BBxOdPQPh1tBDVCx+5aWE9SLf2AC823NVsJT
         k0dJhRttbY2ukejCmq0PXH5hDL7er4/bMqJPSechciMEi7WxOVki1rvHq4CI2AJjrUCl
         Agww==
X-Forwarded-Encrypted: i=1; AL+hErHyJjlqCv0K30QWgGzQtZaPENeL4KwcQD+lZd2mUT5u8RgR5AQmcRv7ZGdyfQIuO9D0LHARrESwpzOC87mhGg==@lists.linux.dev
X-Gm-Message-State: AB4q+uH+iLKISHPWvIupryYO2fgkB6yCaCWKFWOUQ+yvLRG6NDXGs70z
	pPjCoy8NnTKhqvkjyfJNdGwwcbQcz+W/OIJH7dak5zfte1oVg2lvfOci
X-Gm-Gg: AZFdTZfLPY8kQdEHjFMoorVaw9wJBNhOgLn2iTgdZ7fC3LjRi7AKRue3op15M0I9B+Q
	nQ8cDRVL7E1rFmI8FZAHFX15WbFZbGCup+h4QIM1kll4WETb7lquOn7QSIfM/4hQty3jHdbwWMZ
	VLQP13JWXo07xim038OpTuSopWNsld86CSrQ2LfkBHatyM9SceyldrzGE18sOKNFPMUL78oXYRA
	b7dbufwzde2NR4Vp/va4JScYG2SCQHGf9DuOjFQkKsnSawR4nMo+SPUSm5hhuarC9lpuADD0FIg
	phXn40z8KVOU5WVebiknUmhrQrAdMt4D1FTrzlcyWNaowSQJwvvyocoVZNp1OhYzKl6pXsblvI/
	yIghjBtGXqSatVK8P141wXXBNJx/FqS+HvDr1TXvKXmjpvpYLs+cKxSr5Q84jgMruZ7L/K/x2Sx
	C3l6qm6fBs1mPuObR6SEzydHyob4jCy7J5yOdIL2GcJjHM+cA6J+i3piwpZ4OUeu0/dNUf6znkX
	8hx/orHdj9HACxT4RPjWSTpRNBRoowHeTWg0ElDZ7vf+A5wozMgCaGOx+54i3LSsOPU1DIl15nv
	GjJNU+IZKS/bIrpOL3MIjvYOeB4oyeePFaAaH9M5hbl0aFycDfmzB5Mxj3En
X-Received: by 2002:a05:600c:e554:b0:4bd:c1eb:19a1 with SMTP id 5b1f17b1804b1-4bdcf8cd934mr274955165e9.22.1798553458026;
        Tue, 29 Dec 2026 06:10:58 -0800 (PST)
Received: from [192.168.18.21] ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2bab3baesm391774205e9.9.2026.12.29.06.10.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 06:10:57 -0800 (PST)
Message-ID: <69986266-09e2-4114-951c-865ba9814156@gmail.com>
Date: Tue, 29 Dec 2026 17:10:56 +0300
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
Subject: Re: [PATCH net] vhost_net: do not busy poll a virtqueue without a
 backend
To: Jakub Kicinski <kuba@kernel.org>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
 =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, kvm@vger.kernel.org,
 virtualization@lists.linux.dev, netdev@vger.kernel.org
References: <20261228140258.290752-1-omermetekaya0@gmail.com>
 <20261228145114.299232ff@kernel.org>
Content-Language: en-US
From: =?UTF-8?Q?=C3=96mer_Mete_Kaya?= <omermetekaya0@gmail.com>
In-Reply-To: <20261228145114.299232ff@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/29/26 01:51, Jakub Kicinski wrote:
> On Mon, 28 Dec 2026 16:51:19 +0300 Ömer Mete Kaya wrote:
>> Subject: [PATCH net] vhost_net: do not busy poll a virtqueue without a backend
> 
> Please don't tag vhost changes as [net] unless you specify a reason why
> they should go via netdev and not virtio tree.

Okay I thought net.c should go to net like virtio_net.c, thanks for the
info.
