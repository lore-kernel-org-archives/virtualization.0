Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350427;
	b=2lnyWewuqD1A4w6aDez31A2BEC+Gexqiz8+L2+QBQUFpj7d6YyKg5tgygf++LDnRd2k7
	 zYcWqVPg4AOsTmxJn7q93ji3nCV6QqRJVBcRTxFd/jTcoft9uyoNxDUOKgVSD+Sjs1Nic
	 DHNcFDjOma4dEZUeOkA/Vvs0bJciywOoBABxLJTanSUItM7qRiWGDmM8OOP/0Mqgo4Y4k
	 Sm9sNTdd88n4d1XEXb4T4+/BOxIi2VlAMuKvL281JBV227OSLGHpPelm/bWGLDA9WTllW
	 j+0eJgScyah3BEziu0rFZkIbkSjiUBhbt0ko4MLOjBQ4TxtjlrJ5UxtVOuw1/pnj7Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350427;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Y3X3RRYAE7Rj0fy2L28v0rrEhhJHWvPxIf1Yl9XYWx8=;
	b=iVoWTaKtFklxiIM/BeCdR9R2Gd7KBUTGQOydQPFHwFSobn3NVsS9Y5K+1p6y2Z1kHca6
	 dGtwSXdX16WPKcwDyEaxtA+2942hPPJ0DtaIDERQLqMvKowtfZc5S0d4ddwwyYYLnOivO
	 y3V3FzVxGZxExwRn8WcQlqcgWsnSIbFpCvJ11skgdM8YKIYW+evUv8piEmcqyRXYrQ12E
	 i6MFUETW9KC7tr3dnIy70zUGtRQnUOE9d8pFK0+6Aq+bXgiaaYbVHicHmtUXxpxwKqTDo
	 WJ5VsarXYWIF/9sMByFyv+ronnJuoNq7PX5OHk3XNnGmf/PVe+gtjyM4GOhSuxVqlBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=vTpIDVYo;
	arc=none smtp.remote-ip=185.226.149.38
Received: from mailtransmit05.runbox.com (mailtransmit05.runbox.com [185.226.149.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76E42606A329
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 16:00:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76E42606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=vTpIDVYo
Received: from mailtransmit03.runbox ([10.9.9.163] helo=aibo.runbox.com)
	by mailtransmit05.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xdUwz-003JWy-JB; Tue, 15 Dec 2026 17:00:25 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Content-Transfer-Encoding:Content-Type:In-Reply-To:References:
	Cc:To:Subject:From:MIME-Version:Date:Message-ID;
	bh=Y3X3RRYAE7Rj0fy2L28v0rrEhhJHWvPxIf1Yl9XYWx8=; b=vTpIDVYo+UG978AOWy6tU8NO9P
	MwRqNib/Nz5zTUfjHne//UOQ6mZoT7kixpT+5mud135CibN8dlKAZyQ+0k6bErpfrajICGwgA7luT
	mB7fCY3RgRYq5jyzqyM4eDERHvuBfHvvSazgu//eKl2FZ20KHZoAaaEIzQdWSGPRqNb3Y3L6ley2D
	aTGwiHsL0o4Y6Ksl83/OnZ2QoiXlhIfDTGpF19k3f0lZT5VwN8rkqWxJBuCX17iqoQaRxOUZWbjy6
	etYkEdCp+xaNsGK+m7KHEOAS3+PmhPxqPwsAxy3RLJUfd2ONYxH48BRUOSXthMdL7MbfbBEL+TMCS
	3ol08REg==;
Received: from [10.9.9.72] (helo=submission01.runbox)
	by mailtransmit03.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xdUwt-00082h-RN; Tue, 15 Dec 2026 17:00:20 +0100
Received: by submission01.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xdUwl-0050pl-2l;
	Tue, 15 Dec 2026 17:00:11 +0100
Message-ID: <514eb697-ae40-48aa-95df-97ab292bfae2@rbox.co>
Date: Tue, 15 Dec 2026 17:00:06 +0100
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
From: Michal Luczaj <mhal@rbox.co>
Subject: Re: [PATCH net-next 0/3] selftests/vsock: support virtme-ng >= 1.41
 in vmtest.sh
To: Bobby Eshleman <bobbyeshleman@meta.com>,
 Stefano Garzarella <sgarzare@redhat.com>, Shuah Khan <shuah@kernel.org>
Cc: virtualization@lists.linux.dev, netdev@vger.kernel.org,
 linux-kselftest@vger.kernel.org, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>
References: <20261207-vsock-vmtest-vng-v1-0-8eea9c753c97@meta.com>
Content-Language: pl-PL, en-GB
In-Reply-To: <20261207-vsock-vmtest-vng-v1-0-8eea9c753c97@meta.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 02:19, Bobby Eshleman wrote:
> vmtest.sh doesn't work with virtme-ng 1.41 and later. It sets up guest
> ssh by hand using virtme-ng's private kernel cmdline variables, which
> 1.41 changed, so no sshd starts in the guest and every test that needs
> a VM times out waiting for ssh.
> 
> This series makes vmtest.sh work with 1.41 and later by switching to
> virtme-ng's own ssh support. virtme-ng sets up the guest ssh server
> ("--ssh --ssh-tcp") and vm_ssh() connects with "vng --ssh-client", so
> vmtest.sh no longer depends on virtme-init internals. The vsock_test
> control port gets a slirp network of its own. Older virtme-ng versions
> keep the existing path.
> 
> Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>

Works great under 1.42.

Tested-by: Michal Luczaj <mhal@rbox.co>

