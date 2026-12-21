Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797852066;
	b=Eo9VeNt3Hvm3EAwej9kDrih7v0yIwyt2MNM4H5IGu/TR4p9XCvaXgXxOp1rfCgFjFXmM
	 gN9Hq+0BHgg5NVO6Z/BNCLZ+c8NXooFSKIs4Um8OLniLQSj0FbHjBQoaZ07lGcEdPVBzQ
	 +LfNv0SdxeVNHKJ6p2qaYaBPi/i/0ZMbL0EFWlxAFffPeM87kVRofkcFxrbyNWV/w5VBo
	 t6CYFs46MqX2hzs4zaNq0uJFYohhOzEA5fAtOzfkZi77ibYj5hE+Q5K7LDBVreS7TB/7Q
	 aNOJOblix5ebXph+mI6iEOznI74bOFdwpGXPd8vdKcMcyU/Wl+n48FzJ6dyrEk6M2xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797852066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=qXKn8WN1TO5aewESuX6AMaO6QHsi0tTk+3bjyeA+wSk=;
	b=mAYf1Wd9rY6ab6wNv3HkSYUTVr77KfujU757sSYcMO7rFgdD07OAV1f4AGlT8dyl1yTo
	 SoMBwu+jiFgXlO0s+rpcHTQVju5fyffEsqk3lYwtCtEv2+0Zkrwe99+PXoqqm/l6uV9z+
	 bW18U3RVKWKw7hc9Smx4QS0BxGvmYUWL4LVc6xgA3BiM+CuEGJo1615Ba8fh9RewYwuMp
	 aWK6ppDexHYYEONKxjgWCwuS+z57sb3n6xRZlKiqNRGk3qpog0a8jmQChJ3BMYgCaYsFx
	 yx3lRPrPAVrgQJXsbCw6Y+NBwnVRB8Bf6+4PutEOq3RXaK/zLdoxjBzATyLaiP5eCRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g0VR9FGA;
	arc=none smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96C4F606A333
	for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 11:21:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96C4F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g0VR9FGA
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c3a2d1c96dso4060195e87.2
        for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 03:21:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797852064; x=1798456864; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qXKn8WN1TO5aewESuX6AMaO6QHsi0tTk+3bjyeA+wSk=;
        b=g0VR9FGAUy3hWlzgoDJLNq+jlNw7uhZiQTGHWDLnVD18KdofV9/ZdH7iWDWKUlA2Dr
         Ulhr+AeZF4H9Q7BJ4vqFw+Z3quUrptF1ZqV1ftL0crB+0PrMSIDakBj6xcckei4SQ6y4
         bVLkv4BefCk2J7sH9x5g6JLwz624d8EAGHq7wK4yteKaBKmm8FCJItx2nS6jUMSS9zQW
         RvmNff/k0LwIAbH+XDsc1n4C59Wea5mppfMvlekcfizfAoHeXYCZ9JvsEu3zajaNP6Kp
         Z2pDzD+rqWX4IM1e7OccMveKcPmAtU4QKuu0hvcJz6ml4N8LJjrn80/4/3x5q7uR9rsd
         Uc9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797852064; x=1798456864;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qXKn8WN1TO5aewESuX6AMaO6QHsi0tTk+3bjyeA+wSk=;
        b=HL7OdVinEBsIkL0VPF6W3fdB3NRey5iZMf2Ps/E2qAJ6lb/EyuEnMKPkBOxEWSQ4KE
         QaSfRG9eVI5hNk9tJYJH2pps/Zvdkcud85diz/bv/qJubMVQqABlsal5GCvXo5dMDF2K
         Q1/AJiH7Vlt3OdfHKMRKR4cZ+XQkpIGbeY1F+2rjnUHe3sBKsdUqv2THTxf1GzqPjG9h
         1OTouOmHGIwMrwLwRfae/aHaXYF0OmCYFkYaXqAvkmIm2NsJeFv0jIg/XnocKza6Nr8x
         bSkmIqFVgMa08M605I6npcgsImgS6O8u22gJrMZiG0SPwKWjKEudRAqm4SZdt3wjKxiI
         2TTw==
X-Forwarded-Encrypted: i=1; AL+hErF2rura5JnqW63ty9i1qwEjqRi/JlvGIF3IRfQ+lmpWzoQTtWX6emnYQCpo/wLNY5d7eRcpzCkaxU/WQA4Ktw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHW58yRaMzpYtPg8l9lYVthyhp9Fjg0s7a7huqIckHxF4jpSvwT
	2H+x+hBAZRl087V7N5qLQ8aOkhIa/KB5YPWvK+q4XknQ9ChBkoU9TPjV
X-Gm-Gg: AZFdTZen7V2GXC59Zrijg3rBtytFL5CjjzCDAl0M7ALLvqLFgRcf/Hi9l3JXySZCoC2
	rU5L1DJ3X6ueWSZ2ZR9RZE+swAeXxyoFmIkZdWKS2H/xbxs4GN6qUcgxmu99G9c4ltmNMqYhMSy
	fgU5RHP4AI/7urqkv/Z5A2lJZlnZRaU+M5sElZcjtQ137jfKuX/heeVfr9cVZAOoFOt/kTI0971
	Eykq1J3ya8D1HeDhv/L26ttIa9g3ehm8+kA66zV3JIXatxNOvu2g31PXMk0Iq1fR48pdjFJ8Nn+
	3GBMU9tT6sNECtQpdvA4WpGPO0aLFOOmzbQFuLT5b2gzQk78CpyWsRIPWHkRAdnwetSFr/gzk9x
	hd3V8sqx5Km693swtx0OFmrm7SMWFVKwkmbWe4tlS9BAlgb+qRuFKJFRC62E03V4t3UVnZA87Rm
	f5pcXOMIa67JpWW8FfXlee8MB87j5I2fN2oPJxAkdiBCXxB72rj+HEALbm7mbEHH+fiH85bwckn
	/v+Vag2g15NZK7luFVi04LKRup7b7+5g5L4goBzY7VUGPjSLFJs2uwirbVmN/Fv9M5KStMgFJBv
	KKoWE0utZEuKsKTLEJKldZaNkslgfG4vKxYkAUrJ8mZ7ffTW8iy7jqSxg2drZXJwN3UsDmuXo0b
	7Q42Td4X6LFMyX1MaP0IwTfiQCEtGmIMJkvvEb5MmQofledt8u4QS+vvJ
X-Received: by 2002:a05:6512:2520:b0:5c5:8110:fd07 with SMTP id 2adb3069b0e04-5c58110fe83mr1340407e87.67.1797852063119;
        Mon, 21 Dec 2026 03:21:03 -0800 (PST)
Received: from pc.tail250202.ts.net ([87.110.86.243])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e8d68b5sm1371084e87.12.2026.12.21.03.21.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:21:02 -0800 (PST)
Date: Mon, 21 Dec 2026 13:21:01 +0200
From: Janis Edvarts Lacis <janislacis06@gmail.com>
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, 
	Yaohan Li <shunsheng1218@gmail.com>, kvm@vger.kernel.org, virtualization@lists.linux.dev, 
	netdev@vger.kernel.org
Subject: Re: [PATCH] vhost/net: drop the second grace period from
 vhost_net_release()
Message-ID: <pspk2ivairov3r5gelnxlbl22ewgu76bxqrhtjpqa3o2obzzky@zfpghp6fqvjt>
References: <20261220-feat-vhost-net-release-gp-v1-1-a9609d0983d8@linux.dev>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261220-feat-vhost-net-release-gp-v1-1-a9609d0983d8@linux.dev>

On 20 Dec 21:04, Qiliang Yuan wrote:
> vhost_net_release() waits for an RCU grace period after putting the
> sockets, so that vhost_zerocopy_complete() is done touching the
> virtqueue before it is freed. Since vhost_dev_cleanup() is called
> with sync set, it waits for a grace period of its own before freeing
> the workers, and that one already comes after vhost_net_flush() saw
> every zerocopy callback drop its ubufs reference.
> 
> Closing a vhost-net fd thus waits for two grace periods back to back.
> An off-CPU profile of VM lifecycle syscalls on a 32-vCPU guest showed
> close() of /dev/vhost-net sleeping about 5 ms in vhost_dev_cleanup()
> and another 8 ms in vhost_net_release(). A VMM closes one such fd per
> queue pair, so tearing down a multiqueue NIC pays this per queue.
> 
> Drop the synchronize_rcu() in vhost_net_release(). A callback that
> can still be inside its RCU read-side section has already dropped
> its ubufs reference, so it started before the grace period in
> vhost_dev_cleanup() and has left the section when that returns. No
> new callback can start, as the backends are already detached.
> 
> Closing owned vhost-net fds, with or without a tap backend, takes
> (median of three rounds of twenty runs each, range of the round
> medians in parentheses):
> 
>   fds  backend  before (ms)            after (ms)           change
>     1  none      11.82 (11.75-11.83)     7.81 (7.78-7.83)    -33.9%
>     1  tap       11.63 (11.63-11.69)     7.70 (7.68-8.60)    -33.8%
>     8  tap      100.73 (99.75-100.79)   56.65 (56.51-57.91)  -43.8%
> 
> Fixes: 803b45f83129 ("vhost: synchronize worker freeing on vhost-net teardown")
> Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
> ---
>  drivers/vhost/net.c | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
> index 4b325e771645e..d14b944905186 100644
> --- a/drivers/vhost/net.c
> +++ b/drivers/vhost/net.c
> @@ -1452,14 +1452,17 @@ static int vhost_net_release(struct inode *inode, struct file *f)
>  	vhost_net_stop(n, &tx_sock, &rx_sock);
>  	vhost_net_flush(n);
>  	vhost_dev_stop(&n->dev);
> +	/*
> +	 * Rely on the grace period in here to also cover the zerocopy
> +	 * callbacks that dropped the last ubufs references in
> +	 * vhost_net_flush().
> +	 */
>  	vhost_dev_cleanup(&n->dev, true);
>  	vhost_net_vq_reset(n);
>  	if (tx_sock)
>  		sockfd_put(tx_sock);
>  	if (rx_sock)
>  		sockfd_put(rx_sock);
> -	/* Make sure no callbacks are outstanding */
> -	synchronize_rcu();
>  	/* We do an extra flush before freeing memory,
>  	 * since jobs can re-queue themselves. */
>  	vhost_net_flush(n);
> 
> ---
> base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
> change-id: 20261220-feat-vhost-net-release-gp-1518f1b3efc4
> 
> Best regards,
> -- 
> Qiliang Yuan <qiliang.yuan@linux.dev>

The patch looks good, I'm not sure the Fixes: tag is needed though -
this is more of an optimization than a fix.

Reviewed-by: Janis Edvarts Lacis <janislacis06@gmail.com>

Best regards,
Janis
