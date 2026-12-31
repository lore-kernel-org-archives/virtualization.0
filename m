Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798716113;
	b=IqjL1KljS05zXWonCYIOGaXK2K9JM7JRiTouHco6lOAk6SSxJMkMb/ZsYwF1wwfkf4Vf
	 NW73ySbZJ6jtVHs1ZiF0kZXlLY49K/VrdFqAxoLbKRZwIzOmV0i/ke3LXww1e+Fr8KAXZ
	 2qwnbZYrsov5sS/MGTogTzeaWA9nekVgvUYGzMeihE9G3gBw/+el+TErTE0nPi1J6kPpZ
	 ky5h8hAGjn/85u5F2EBJCTk9oZCnQdv7R/rYorjVTsaobEIM9oMqkeefItDZvUVoFxw1V
	 ihqQpan/NawjkByz8+5+COuws3wU2R5dO4VDnVKL7xidJImAJdvoAwjI5fsvCM5TI6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798716113;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=T5+DYX4UpAkaBF9FdwshqAsDOynfIDF8DvCMyEB+hKw=;
	b=MhGtU2yRsbj6HuAM2OHPOukgeLXaSK9pxnYqGV0bRP4SlOfp+rBVmQxLFgd8jax0SXlb
	 g7rBFRukwiDdvtQvW7mGN6yAhglzNC8m2cN1Cmy2K7Bgf2zGF7pM2I1Lx1mgF6GUJlmtn
	 bScDKKoI/zbXhqxH2jSafiVuLEeqkaX84tHPHRnaOKf0a5ep3s0eFZirH3o2d9u+Cv+IF
	 yv8m4kQYEAdMcIcM0GZXTfUZYy+gDPUMw7uz3LkUTNa9jJcY47FFvnw4ou9rrjgvNj4QZ
	 rJXNFjx/oPZW1I5xLWf/4prKkuwLZ1QJMpLGImh/fXkWuzDwi48UHUVqL85r8/Z/jDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="t/kve9uU";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11F6D606A683
	for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 11:21:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11F6D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t/kve9uU
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so51836345e9.1
        for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 03:21:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798716111; x=1799320911; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T5+DYX4UpAkaBF9FdwshqAsDOynfIDF8DvCMyEB+hKw=;
        b=t/kve9uUF6QPf2DxklCYA5sLb5vb7+VW8rryCccGWEB8CwxExVQER8W2oo9LMLWH1k
         SCRpKQ7TM4m4m8ituwsbS2mYchRYtl2ncEiLqfU2+9DeeU/EWK3SjChzKiJxMj7Jxu+9
         2erSWVMJNnER/lzLtKgM5wE+OvtmUG0qGUZOKqiNC4qu7a2vMesviFNhRV0O5WA3maZC
         2l8q/KLPyxCx3UVZBVhv173k23ZdT0vtl9ugrN9gLlbDUXZ3hYXkHAVJrR241pLPbVuI
         xjMftZkb5chp7RtTIvel+pmU6mlJwrYQHC6sG6bqzE1VaC9nH/+xmn5gfEroH5HUZNGi
         zTWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798716111; x=1799320911;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T5+DYX4UpAkaBF9FdwshqAsDOynfIDF8DvCMyEB+hKw=;
        b=H+EshrnC3olrtdg799wAOuga9PccqkF4WojcdDFaIGzEnpKCRHhJsZwY313k+/0ymv
         7BPUQzgR8oRmKzv+6AnsIG5y4fu/EzLaIAYXiUCoM+JUjgILhzt1mTIlmXOjjQ8E0enp
         dJnDCNKsZAxrN1UHL9+N2JUkBxsbWYY5hhgm1kxa3dxAxWnq4It1nFUqpJ56yYn9KJV4
         7q8kWpDtkZTHu4tWWD4v9z/NfFubvIgzrt04giJFuGcvihMxs0XDR0ymdVKVXLu7KCL1
         0lGvA0iDIBDz1ko5G0EsYvgPcCJVrdD8iuT2RJkgVds/uu9qHJysHau6ch1aD1elbItW
         6peA==
X-Forwarded-Encrypted: i=1; AL+hErHL/sheIeXw6zcK3euayuO4PcGLE07pdK/RgPoCL8HtNLcPkg5+zNRg46GKG47wbxmnEjRWNGLWwTozC+COvg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHB7kdTrVwvhrJrfr3DA92uDIVXCbesjlD9jzsboyM/N+i49ySc
	zBiheRoVfgImRpm12XxhJtjFIXoIEdulZCoc1E8/yPjPga6OCpFgW2HH
X-Gm-Gg: AZFdTZe4jvV/V9ipedSvzmjn1XdPKC+J9/9MpNk6VPTE5gHjEYSEYzpOz49inSMBm5k
	Wx74hsECnTcaNfHdi+P42RtLIvqykKjnTgRIdaivdcV9ocszW93eYShpPZQE39iOJNiycdHhM/G
	Wezgao4XKXMH8PmRt2IwbOelG98MilpHYLfpYk08IRygE5ttqj8sCsreQ8kpzELgWPgleBNx28+
	hY5MuBSLDTbZ8P8E/R/gph9CGIwzylI0//U68eGrPph/SumWipf2oHLz/oAx3WwkBpxytgo1oKd
	bmrc5I2Bbr+3q4MCsCavakJnunOL/niKP10ubpw9O0UWlbGeSNFSEtPVPMVBPR1xcPwOUj3R3Tq
	Tx1q+KR7c7kKHRqnrxph7IZGzs2iPk9PlKX+fqrI+Dy6n7A0NkDiouMwiTK8dwwmqeDlpHEa1Eu
	0Z57xwOPMtaZCIBfs4KIurxvI0O9AUQUuezoYj14HUV9F4axqLJyXcx8P4hRyxepHJQ0LdkLSaC
	fGGxI8paeysZNPOpwQc4pQaHj7V2ZPdL2Wbg/9mlHzIg/cDg25AW8Xa8KKlFGNhNFE0vCxMwPEg
	ZWGLnBimPkCzlcTv51qavgTMOMXVWxSylVdq6v+CcXUZPj0gqe1GckgquvyV
X-Received: by 2002:a05:600c:4ed3:b0:4bd:b775:74eb with SMTP id 5b1f17b1804b1-4bdcf8b89fdmr477436715e9.29.1798716111228;
        Thu, 31 Dec 2026 03:21:51 -0800 (PST)
Received: from [192.168.18.21] ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm612500255e9.3.2026.12.31.03.21.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 03:21:50 -0800 (PST)
Message-ID: <cd487c8e-79a8-4bb1-97e2-268e5088859a@gmail.com>
Date: Thu, 31 Dec 2026 14:21:49 +0300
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
Subject: Re: [PATCH v3] vhost_net: do not busy poll a virtqueue without a
 backend
To: Jiaming Fan <fan.jiaming@hotmail.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
 =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, kvm@vger.kernel.org,
 virtualization@lists.linux.dev, netdev@vger.kernel.org
References: <20261231093431.296805-1-omermetekaya0@gmail.com>
 <OS3PR01MB10251BE22A23870BF6C6A8092E72FA@OS3PR01MB10251.jpnprd01.prod.outlook.com>
Content-Language: en-US
From: =?UTF-8?Q?=C3=96mer_Mete_Kaya?= <omermetekaya0@gmail.com>
In-Reply-To: <OS3PR01MB10251BE22A23870BF6C6A8092E72FA@OS3PR01MB10251.jpnprd01.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/31/26 14:13, Jiaming Fan wrote:
>> vhost_net_busy_poll() disables and enables notifications on the paired
>> virtqueue without checking that its ring can be used. When polling from
>> the RX path it also reads the avail ring of the TX virtqueue.
>>
>> The ring addresses are only validated when a backend is set, so vhost can
>> access a ring that is not in use or was never validated. A backend alone
>> is not enough either: VHOST_SET_FEATURES can clear the ring addresses when
>> VIRTIO_F_ACCESS_PLATFORM changes, and with an IOTLB the metadata has to be
>> prefetched first, as handle_rx() and handle_tx() do for their own ring.
>>
>> Leave the paired virtqueue alone in these cases and keep polling the
>> active one.
>>
>> Found by Sashiko. Tested in QEMU, 30 runs each:
>>
>> - backend on one queue only, both directions: used->flags of the idle ring
>>   is overwritten in all runs without this patch and in none with it
>> - both backends set, ring addresses of the RX queue cleared by enabling
>>   VIRTIO_F_ACCESS_PLATFORM: GIOVA 0 is overwritten in all runs without
>>   this patch and in none with it
>>
>> Busy polling of the active queue still works in all cases.
>>
>> Fixes: 030881372460 ("vhost_net: basic polling support")
> I replied to v2 by mistake, the Cc: stable comment applies to v3 too:
> https://lore.kernel.org/all/OS3PR01MB1025169B28D8DE0157E19E476E72FA@OS3PR01MB10251.jpnprd01.prod.outlook.com/
You are right, but they still do backport when I dont Cc: stable, and
when I did put that for once they told me its overkill, I am not exactly
sure when to put it or not so... Looks like some bots/automation handles
it. But yeah I should still add it when it is an "important" fix so I
can put that and resend after 24h if its not applied yet, thanks for
reminding.

Cheers.

>> Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
>> ---
>> Changes in v3:
>> - Also check vq_meta_prefetch() on the paired virtqueue, and do not read
>>   its avail ring in either direction if it is not usable
>>
>>  drivers/vhost/net.c |   18 ++++++++++++++----
>>  1 file changed, 14 insertions(+), 4 deletions(-)
>>
>> diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
>> index 2adfe3678f..cc92391525 100644
>> --- a/drivers/vhost/net.c
>> +++ b/drivers/vhost/net.c
>> @@ -558,6 +558,7 @@ static void vhost_net_busy_poll(struct vhost_net *net,
>>  	unsigned long endtime;
>>  	struct socket *sock;
>>  	struct vhost_virtqueue *vq = poll_rx ? tvq : rvq;
>> +	bool ring_ok;
>>  
>>  	/* Try to hold the vq mutex of the paired virtqueue. We can't
>>  	 * use mutex_lock() here since we could not guarantee a
>> @@ -566,7 +567,12 @@ static void vhost_net_busy_poll(struct vhost_net *net,
>>  	if (!mutex_trylock(&vq->mutex))
>>  		return;
>>  
>> -	vhost_disable_notify(&net->dev, vq);
>> +	/* The paired ring may have no backend, or its addresses may have been
>> +	 * invalidated. Only poll the active virtqueue then.
>> +	 */
>> +	ring_ok = vhost_vq_get_backend(vq) && vq_meta_prefetch(vq);
>> +	if (ring_ok)
>> +		vhost_disable_notify(&net->dev, vq);
>>  	sock = vhost_vq_get_backend(rvq);
>>  
>>  	busyloop_timeout = poll_rx ? rvq->busyloop_timeout:
>> @@ -581,9 +587,10 @@ static void vhost_net_busy_poll(struct vhost_net *net,
>>  			break;
>>  		}
>>  
>> -		if ((sock_has_rx_data(sock) &&
>> +		if (((poll_rx || ring_ok) && sock_has_rx_data(sock) &&
>>  		     !vhost_vq_avail_empty(&net->dev, rvq)) ||
>> -		    !vhost_vq_avail_empty(&net->dev, tvq))
>> +		    ((!poll_rx || ring_ok) &&
>> +		     !vhost_vq_avail_empty(&net->dev, tvq)))
>>  			break;
>>  
>>  		cpu_relax();
>> @@ -591,11 +598,14 @@ static void vhost_net_busy_poll(struct vhost_net *net,
>>  
>>  	migrate_enable();
>>  
>> +	if (!ring_ok)
>> +		goto out;
>> +
>>  	if (poll_rx || sock_has_rx_data(sock))
>>  		vhost_net_busy_poll_try_queue(net, vq);
>>  	else if (!poll_rx) /* On tx here, sock has no rx data. */
>>  		vhost_enable_notify(&net->dev, rvq);
>> -
>> +out:
>>  	mutex_unlock(&vq->mutex);
>>  }
>>  
>> -- 
>> 2.43.0
>>

