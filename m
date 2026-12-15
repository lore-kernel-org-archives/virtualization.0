Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319921;
	b=OF3ujpzY+UXYl0QAEi8TJOS5fuxW9+GBZB3E/95+4CCtQ0MxOngcbjz/h+MXX1lQzQKK
	 YTMPYZIt66tpx8v77vJWAUmGdaj9Yn5xkgMZ1fr3jbMQcjnbYAhpsxAtS5j+8Hk+cC0EY
	 4futlYVRKlW26MZ/Ik1dCliYrzFywHJtrBJcLLg2HxW1dhvOcoT+Dc6LLsEb7imqpcWF9
	 2zfT7nnmzpvRuB4fNtQDXCHugQHPNJne27id2oYZnXt2eynh63VgbnXqyuep25cdAFF8n
	 P7UHsyVRDZbll3GwyNKpdbtSFNQVAtGljGEFjdOoz48UMca+tMzc6xxIo7RqSL1M0Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319921;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Tb0o6wXNqqYhWhwX1INJMmaeSNbeOhc2Va5bT7iY/zU=;
	b=pX6s8MPebNXq+77pinPKBfN9k4Jrn6NCGWkRQrhSE1LSUnHlRTa2IsmAYIl1IZVdWZKs
	 2wzoITY1RPxuSfsYsPN6fPJNZfLl8W3CkDdQJr9mcz2yqHSMOPQdfyynoYL0hGRyD3OHo
	 050RNc0XqIVHNFvOv4Zu/YG3ktiVPo5De8ILe44ZJU7EqZ1d6EoJDga9jM3WnbpTAotf+
	 WOOVPfqFKlYhZEd4IkdamA1MYhZP0J9BNBHO74yqOYa4TlUL/bsTD2hZTEqXesD7gBQCC
	 o/ta9SzB4ayKjODOM7Bwb6dqmGJ1VEqnZsq+y8Oz+hyath1TAG5tQMXroF7CIiBFK3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WY4HEsEe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9617B606A681;
	Tue, 15 Dec 2026 07:32:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WY4HEsEe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3A9B1F01568;
	Tue, 15 Dec 2026 07:32:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797319921;
	bh=Tb0o6wXNqqYhWhwX1INJMmaeSNbeOhc2Va5bT7iY/zU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WY4HEsEeO7fDMG/5ShacWCWIvy7Ftd8nTBVRtZ/JhQp7kt7pQWgkLewX22GxFb6ma
	 UKL1bbTY2IpggByi6N3ALBS7bbHrLc/gSoDZ6sHWHhD4+TlYQyyaXsLkamVw/se7PY
	 WEkZlJr8Dv25fQPkMzKNpYLpF/jd+Dp2zjGg7DxU=
Date: Tue, 15 Dec 2026 08:31:33 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>
Cc: Amit Shah <amit@kernel.org>, "Michael S. Tsirkin" <mst@redhat.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Rusty Russell <rusty@rustcorp.com.au>,
	Jiaming Fan <fan.jiaming@hotmail.com>,
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3] virtio_console: treat the ports as unplugged after a
Message-ID: <2026121512-guiding-reversing-07cc@gregkh>
References: <20261214023313.477-1-zhaimingbing@cmss.chinamobile.com>
 <20261215030407.370-1-zhaimingbing@cmss.chinamobile.com>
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
In-Reply-To: <20261215030407.370-1-zhaimingbing@cmss.chinamobile.com>

On Tue, Dec 15, 2026 at 11:04:06AM +0800, Mingbing Zhai wrote:
> virtcons_freeze() frees the virtqueues, but the ports keep their
> in_vq/out_vq pointers.  If virtcons_restore() then fails in
> init_vqs(), the driver stays bound and those pointers dangle.
> 
> Mark the ports unplugged in the restore error path, like unplug_port()
> does: the buffer paths already bail out on !port->portdev.  Plug them
> back in on a later successful restore, make remove_vqs() idempotent,
> skip the freeze() teardown when it has already run, and guard the paths
> that dereference port->portdev unconditionally (unplug_port(),
> resize_console(), splice_write -- the latter even on a plain unplug).
> 
> Fixes: 2b8f41d84699 ("virtio: console: Add freeze and restore handlers to support S4")
> Cc: stable@vger.kernel.org
> Signed-off-by: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>
> ---
> The bot review of v2 found the holes this closes: unplug_port() and
> resize_console() dereference port->portdev unconditionally, and a
> later successful restore never plugged the ports back in (in_intr()
> NULL deref).  The unplugged store is now WRITE_ONCE, to match the
> READ_ONCE in __send_to_port().
> 
>  drivers/char/virtio_console.c | 29 +++++++++++++++++++++++++----
>  1 file changed, 25 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/char/virtio_console.c b/drivers/char/virtio_console.c
> index 69046ae583ba..9cc7dd98165b 100644
> --- a/drivers/char/virtio_console.c
> +++ b/drivers/char/virtio_console.c
> @@ -935,6 +935,9 @@ static ssize_t port_fops_splice_write(struct pipe_inode_info *pipe,
>  	};
>  	unsigned int occupancy;
>  
> +	if (!port->portdev)
> +		return -ENODEV;

What prevents this from changing right after you test for it?

And your subject line is "broken".

