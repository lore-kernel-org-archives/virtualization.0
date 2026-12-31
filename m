Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717560;
	b=oeddOV+iDc8p2qOsyHtmRrJKFlYw6VmIq0Tk/s8udkvwPKBER2HU3YR0PZryhTJvEgvE
	 jQbdbgyKxi1rmzZxAAkhewgPJvM5RVtXOu+aQNwhYgrKuraHgr3eUwJfD22GzJHQX74tc
	 cTFp3YHFBum6lRIvDkx/dDc0AMh25BjDTltcrd+mYU+fhNL7pSPfqikeBA1ZiuSgZMSSS
	 M398K8QwLdQ//P82AhIDdjTB+YpRgf80E2sL/Rlss34ZX52cFsYbal8fUIyjcOpp3UAmy
	 sg8CvVu15SPyH//85vg1ERRr8oQm5SZIycGPWyEPmVroTB0N4BDavZKAgV6/nrG89TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=kO4wNsaR8ZvPdkmniIPbalgalyS9hOuY7U4qKMyXhGg=;
	b=urNWs6Vuwo7BazqIR2XX256/IccBWK8nVZmf89E7vlbQfbP53RCKH66pjDrv3je5cKYE
	 3fcDmYyr/qRSOk+pehT1w2ACWfjuhtRNlZkVkA6/ST/EquAEYEsH0R+djGrOhdrHGcv/s
	 K1a51siSzTkby9jIkQhINFI9Q9+DNa7cVzTl5+X08M+bVwrfsfTqfgwa3nwxFnJ9POYFa
	 0S656XVqDT6ehTW07wcY49T3dNPV59zD1sjpaQaVnKdDoonWC7tByEik4PNe99+VD/ujb
	 EMBCnE5PngZ/OzcNLlrzAn2cJdVsNdP9sEH1wL3rYjO3J51azEldslPKBHCqO7ZsZiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pl3jbtRB;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89F6A606A68D
	for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 11:45:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89F6A606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pl3jbtRB
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bf3936422aso28240465e9.0
        for <virtualization@lists.linux.dev>; Thu, 31 Dec 2026 03:45:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798717558; x=1799322358; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kO4wNsaR8ZvPdkmniIPbalgalyS9hOuY7U4qKMyXhGg=;
        b=Pl3jbtRB15SmWA+M7U2eWcpfajQMAjnpUZVZ9vcy+WoGAYOoe1xXHr6twMjBAWDqxA
         OchDIKjFJctPmHZJY0EEhmm1rubmTDvZdIY503C9k5fs0v9ESbMtZ5+G3QMTgh+56OrP
         U516Wo9MnJSDk0F/+FCiQDL4LokHuPNrT6qIc15sxkGePNOxExcSTYYeSIU0wH06Npey
         SRb/0RarGlfI4Kxm1er/YcPMgKQIdfzLqHnYAcwBuBchhmoVfhgzPfy/qWQUY3euyEMb
         llMDMq0mfRGlARB0N7SJoTIcFy0ccGK0n36ISXRCt5HbDU+TfeyFi05a4GrJyWi6VGGe
         Bm+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798717558; x=1799322358;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kO4wNsaR8ZvPdkmniIPbalgalyS9hOuY7U4qKMyXhGg=;
        b=t7BFRmBtj/pwv7SSc6YpGLal3wXCuLXB775TKtmZSY7Z5mQef5L4BWoj3TN+Z6lOhO
         WGqzHZYln8mU57oVpfna+JR7IwVMuJ61gz2W/RtBx6ZSj9kYGkJ7Z1UAC2wxOmokS7v5
         jbDZYOmejsjUatJ7i3HVut1x9t3nHwn5U70xyTyCDxrOkhUQMFvRVCPUwkU4JDtufjwD
         40crQuWN+9TZODPpbE36frtUnFy6E3kCone6J+6llnNl7Y10fgB9MG9IcTFyWvkq3m5j
         lBO7p1cgJjXuGVjhDBSzihhbWAVxUrw4sMs2gC69QlibaphS8LmPYKkra4jds6Tz1DLC
         9Hwg==
X-Forwarded-Encrypted: i=1; AL+hErEXFNulm3H8nxRaZJ3r1iLyY0Lr5dFg5/KXVYCRwbY70t4gLiqEDPMgPTN0tRFmLU3HrksF2jgwkMCOXM8gEg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHvfs593if22GcM1SHrncgyw9gt8RIvpzGQ+u9fV/T+K2hDzcuK
	fful21/jC0aYqZhvuGVKnUDJPxdpCEaG5OK+QfxiXdaXCGGZCWbuPJqJ
X-Gm-Gg: AZFdTZftr0oiTOeyTbHJ6cuThXqn7uRkApCyRaD40I2E/yCscDVouDyxWmF5ZBXqSav
	R1mgPTYmJXoVqAm2Jqd0UxWTN4GliWeaqBPLIF/K7riA+5X4RlcdJI+IZ0ElsazokGiBFIQDCTc
	zoa4Ci288VGqP5tEKMyR9PmioZ8bqdIaxJvQk4amIKVcJf+O377nRYBgYapJoVcANbGG7OEcpFp
	e6uyjKe82G3X3q43U2CCxhOUoybzb6BJhdGj0ey/vBaLcjap00Efmrbd9WBTja6w1lBrQ3gTrEq
	1LL3/BvgSTUASRfjkWRhX+vSLloe0bUW0V81G8/9IYMwf875QnAHBOd0sZigPC7zddkFxTpfZHb
	JXarF/ibtWFIUtIfvNhe+rhnOWz8FVbrpyCM8GdZf7lhReNSIlT2MmUPY0Ie85gJwx5PgAMQh+w
	e3WvNaxV6BOzQkxMaVWAoFPb7h/X8oAN3TkHuQ5duVKoPaJjKCg3y5zYv8dxRYADhsz9z6aBS3d
	Opb2PZ9vPaKm7H8o+iUP5wAluCBvZMNYUFssmOZkC063kMjW1+h3uPVGWN4gdul4O3Mn5vT8FqB
	44gwkn5sETo1d0e38PZiuVh7Zry90afivFRJdu4BZcS8gDb5aIGsK04ZuHqG
X-Received: by 2002:a05:600c:8b85:b0:4bf:320e:f87 with SMTP id 5b1f17b1804b1-4bf320e1018mr247593125e9.11.1798717557797;
        Thu, 31 Dec 2026 03:45:57 -0800 (PST)
Received: from [192.168.18.21] ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1718a4862sm15507001f8f.46.2026.12.31.03.45.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 03:45:57 -0800 (PST)
Message-ID: <2b4432c7-f492-413c-adbb-fd630fc35bff@gmail.com>
Date: Thu, 31 Dec 2026 14:45:55 +0300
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
 <cd487c8e-79a8-4bb1-97e2-268e5088859a@gmail.com>
 <OS3PR01MB1025151175E87349AF5D0F934E72FA@OS3PR01MB10251.jpnprd01.prod.outlook.com>
Content-Language: en-US
From: =?UTF-8?Q?=C3=96mer_Mete_Kaya?= <omermetekaya0@gmail.com>
In-Reply-To: <OS3PR01MB1025151175E87349AF5D0F934E72FA@OS3PR01MB10251.jpnprd01.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/31/26 14:38, Jiaming Fan wrote:
>>
>>
>> On 12/31/26 14:13, Jiaming Fan wrote:
>>>> vhost_net_busy_poll() disables and enables notifications on the paired
>>>> virtqueue without checking that its ring can be used. When polling from
>>>> the RX path it also reads the avail ring of the TX virtqueue.
>>>>
>>>> The ring addresses are only validated when a backend is set, so vhost can
>>>> access a ring that is not in use or was never validated. A backend alone
>>>> is not enough either: VHOST_SET_FEATURES can clear the ring addresses when
>>>> VIRTIO_F_ACCESS_PLATFORM changes, and with an IOTLB the metadata has to be
>>>> prefetched first, as handle_rx() and handle_tx() do for their own ring.
>>>>
>>>> Leave the paired virtqueue alone in these cases and keep polling the
>>>> active one.
>>>>
>>>> Found by Sashiko. Tested in QEMU, 30 runs each:
>>>>
>>>> - backend on one queue only, both directions: used->flags of the idle ring
>>>>   is overwritten in all runs without this patch and in none with it
>>>> - both backends set, ring addresses of the RX queue cleared by enabling
>>>>   VIRTIO_F_ACCESS_PLATFORM: GIOVA 0 is overwritten in all runs without
>>>>   this patch and in none with it
>>>>
>>>> Busy polling of the active queue still works in all cases.
>>>>
>>>> Fixes: 030881372460 ("vhost_net: basic polling support")
>>> I replied to v2 by mistake, the Cc: stable comment applies to v3 too:
>>> https://lore.kernel.org/all/OS3PR01MB1025169B28D8DE0157E19E476E72FA@OS3PR01MB10251.jpnprd01.prod.outlook.com/
>> You are right, but they still do backport when I dont Cc: stable, and
>> when I did put that for once they told me its overkill, I am not exactly
>> sure when to put it or not so... 
> I remembered that rst: `fix a real bug that bothers people`, this is a mem corruption by normal user setup with poll-us set
> 
> I think the "ethtool -G" example can be included in the commit message, so that maintainers can understand the reason for backport。

Makes sense, I will do that. Thanks!

>> Looks like some bots/automation handles
>> it. But yeah I should still add it when it is an "important" fix so I
>> can put that and resend after 24h if its not applied yet, thanks for
>> reminding.
>>
>> Cheers.
>>
>>>> Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
>>>> ---
>>>> Changes in v3:
>>>> - Also check vq_meta_prefetch() on the paired virtqueue, and do not read
>>>>   its avail ring in either direction if it is not usable
>>>>
>>>>  drivers/vhost/net.c |   18 ++++++++++++++----
>>>>  1 file changed, 14 insertions(+), 4 deletions(-)
>>>>
>>>> diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
>>>> index 2adfe3678f..cc92391525 100644
>>>> --- a/drivers/vhost/net.c
>>>> +++ b/drivers/vhost/net.c
>>>> @@ -558,6 +558,7 @@ static void vhost_net_busy_poll(struct vhost_net *net,
>>>>  	unsigned long endtime;
>>>>  	struct socket *sock;
>>>>  	struct vhost_virtqueue *vq = poll_rx ? tvq : rvq;
>>>> +	bool ring_ok;
>>>>  
>>>>  	/* Try to hold the vq mutex of the paired virtqueue. We can't
>>>>  	 * use mutex_lock() here since we could not guarantee a
>>>> @@ -566,7 +567,12 @@ static void vhost_net_busy_poll(struct vhost_net *net,
>>>>  	if (!mutex_trylock(&vq->mutex))
>>>>  		return;
>>>>  
>>>> -	vhost_disable_notify(&net->dev, vq);
>>>> +	/* The paired ring may have no backend, or its addresses may have been
>>>> +	 * invalidated. Only poll the active virtqueue then.
>>>> +	 */
>>>> +	ring_ok = vhost_vq_get_backend(vq) && vq_meta_prefetch(vq);
>>>> +	if (ring_ok)
>>>> +		vhost_disable_notify(&net->dev, vq);
>>>>  	sock = vhost_vq_get_backend(rvq);
>>>>  
>>>>  	busyloop_timeout = poll_rx ? rvq->busyloop_timeout:
>>>> @@ -581,9 +587,10 @@ static void vhost_net_busy_poll(struct vhost_net *net,
>>>>  			break;
>>>>  		}
>>>>  
>>>> -		if ((sock_has_rx_data(sock) &&
>>>> +		if (((poll_rx || ring_ok) && sock_has_rx_data(sock) &&
>>>>  		     !vhost_vq_avail_empty(&net->dev, rvq)) ||
>>>> -		    !vhost_vq_avail_empty(&net->dev, tvq))
>>>> +		    ((!poll_rx || ring_ok) &&
>>>> +		     !vhost_vq_avail_empty(&net->dev, tvq)))
>>>>  			break;
>>>>  
>>>>  		cpu_relax();
>>>> @@ -591,11 +598,14 @@ static void vhost_net_busy_poll(struct vhost_net *net,
>>>>  
>>>>  	migrate_enable();
>>>>  
>>>> +	if (!ring_ok)
>>>> +		goto out;
>>>> +
>>>>  	if (poll_rx || sock_has_rx_data(sock))
>>>>  		vhost_net_busy_poll_try_queue(net, vq);
>>>>  	else if (!poll_rx) /* On tx here, sock has no rx data. */
>>>>  		vhost_enable_notify(&net->dev, rvq);
>>>> -
>>>> +out:
>>>>  	mutex_unlock(&vq->mutex);
>>>>  }
>>>>  
>>>> -- 
>>>> 2.43.0
>>>>
>>
>>

