Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798525435;
	b=uXtDSGgS5/RONxsaQ6BEfFkEtT4lhAb86MidLYwvLJgsR35xVis1z5nFbugJu8UhTzqD
	 sT+9MzRn5lskgrRJAHnJjpHWR9oRG1eErzF/S1Ip6NCHwsa6sNKjS8/1cFE0n1TPjZ5IQ
	 1beJ1MyykuUhXjD9jEUAcw3YEc4446tvTgZ2bnY5YOIuFLoqr6/vpwI8Qg+KDrBnVsgvq
	 dWDJltnXnt/yvzd2sa29TvrnloHDXXHCmiHsXszg167dCq6jj1BOM48c+mIIpkRY1EwZE
	 T3sTbztw6r9nPU0z/UOLN3C7gu/rYkbdQa8Tk/eMcegYTKjA86Rk4NfkR+JQfngF/+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798525435;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=Ih+F63EwAanKZ26qIolCAIfLmnpmGCb+9WMW99uyD3I=;
	b=Q2D0nIhi1zQJvcUikPrTO9KZ4lxc1OK6vviZMPqQ+7FVE2Sppb+Wutq93YE1cYZdXF1p
	 pGXTemWltKCps/eYmH8PUAwu3PYVI3eK8vqHNTsNoPhJ1SToqRg42s4r2KkmWK44GJNDn
	 c3VX+jxAbPrDGPlWA4Hf7YonR8vv04LC5BM9yAvrOEcgU1tNRpAdj2qRLdQ3VJM8JlZ/c
	 rk5Hz4fTqY/RoCOB9zj3sEBoR0jRCNrCcwA4g9B1dbLPimiAacWx2BNeS4O38UhXe7t5N
	 //Hr44+JoeHqjxznBzuyf02WmA9l43jEywbmpwQn7q/4mHBFacFwZPoMfVzbejPcGdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=ZIuoxSZm;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B497B606A330
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 06:23:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B497B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=ZIuoxSZm
Received: from [192.168.1.70] (unknown [52.172.102.219])
	by linux.microsoft.com (Postfix) with ESMTPSA id 6786A20B7166;
	Mon, 28 Dec 2026 22:23:45 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 6786A20B7166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798525430;
	bh=Ih+F63EwAanKZ26qIolCAIfLmnpmGCb+9WMW99uyD3I=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=ZIuoxSZmxIefTV+IsmY0ZXDZSHjrTWZMvosZazD5wNBw+lyHp5MZWA9ll6XsPE0Fs
	 d3JHtzgLlZLv+7Gt1++SYqWDRZiE/GxkZswVhs+wSv4wWPVNC4696wWpJSpET5mqdo
	 LDX2nQzPS9YDvlPoHqReoM98SN7Ji7mCA5jcmrTg=
Message-ID: <0df11a77-7ef6-4d2c-aecb-6a5ec83b0716@linux.microsoft.com>
Date: Tue, 29 Dec 2026 11:53:46 +0530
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
Subject: Re: [PATCH net] hv_sock: release sock lock before sock_put() in
 hvs_open_connection()
To: Yangxi Xiang <xyangxi5@gmail.com>, Haiyang Zhang
 <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
 Dexuan Cui <decui@microsoft.com>, Stefano Garzarella <sgarzare@osdev.it>,
 Bobby Eshleman <bobbyeshleman@meta.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, linux-hyperv@vger.kernel.org,
 virtualization@lists.linux.dev, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261229055841.218990-1-xyangxi5@gmail.com>
Content-Language: en-US
From: Naman Jain <namjain@linux.microsoft.com>
In-Reply-To: <20261229055841.218990-1-xyangxi5@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/29/2026 11:28 AM, Yangxi Xiang wrote:
> In hvs_open_connection(), vsock_find_bound_socket() takes a reference on
> sk before lock_sock(sk), but the out: path calls sock_put(sk) before
> release_sock(sk).
> 
> If the socket is closed via __vsock_release() between
> vsock_find_bound_socket() and lock_sock(sk), it is removed from the
> bound table and its other references are dropped, leaving
> hvs_open_connection() with the last reference on sk. When jumping to
> out: (for example on a state mismatch or vmbus_open() failure),
> sock_put(sk) can free sk before release_sock(sk), causing a
> use-after-free.
> 
> Call release_sock(sk) before sock_put(sk), matching
> hvs_close_connection() and hvs_close_timeout().
> 
> Found by static analysis and manual code inspection. The race was not
> reproduced at runtime. Built hyperv_transport.o with W=1 and tested the
> patched kernel with KASAN enabled on Hyper-V (WSL2, VMBus 6.0) across
> 20 concurrent hv_sock sessions.
> 
> Fixes: b4562ca7925a ("hv_sock: add locking in the open/close/release code paths")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
> ---
>   net/vmw_vsock/hyperv_transport.c | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/net/vmw_vsock/hyperv_transport.c b/net/vmw_vsock/hyperv_transport.c
> index 551eabe..7746807 100644
> --- a/net/vmw_vsock/hyperv_transport.c
> +++ b/net/vmw_vsock/hyperv_transport.c
> @@ -427,10 +427,10 @@ static void hvs_open_connection(struct vmbus_channel *chan)
>   	sk->sk_state_change(sk);
>   
>   out:
> +	release_sock(sk);
> +
>   	/* Release refcnt obtained when we called vsock_find_bound_socket() */
>   	sock_put(sk);
> -
> -	release_sock(sk);
>   }
>   
>   static u32 hvs_get_local_cid(void)

Reviewed-by: Naman Jain <namjain@linux.microsoft.com>

Regards,
Naman


