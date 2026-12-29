Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798566466;
	b=TWarP7nE4fBQiyRyzfTNF3hP1p+jqveOyaO4s+ZydS5576OmlVLvhuo1gZoJZcvOv2UL
	 x4MBthJ5aOXPqCcIGCozeCWwHhg6q6wxWiQtSJKAtzMNouRdWCmHYo1ZQ2boj6Wl3Hb+2
	 9GtaqzsPdGJ2AG/wb1cfSj2ler49QpssX+uMglmLZQK1JNJqTxVr3GYhTJuQccKrhWI8Q
	 gSknoD/smLvWIGu4bf04h2pjAxoKqAxUcK5ElQsdqPX2Q953w0sLjyv28b4AzinBWEjjg
	 fV/dIdn2lr1+26iSGI9cLEmyfscPKoKI/HlBNVwPQJ7taC5qciBPXWbtmFkhaufDKFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798566466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=6n+tePUPA2ARIkkecjHqPQfRc7CghCCjvR9lQOdYef0=;
	b=L0SDLCiqvOxmG/VQHoN01bPQcGW0yprBUepk1pTeXze4/+YB2qXNw4Y4VfuyZJNeUSda
	 qGuc2zqgJ95VcxgQo0gN3P8BY9axqwBaWSKur/+Qbxgy17B9Fa+Yo+Ko4bRENE592cY5k
	 BkgaeWQJxJsOMtmUo+V75aHD7EMB+uFqGqIR+aS3eIWALc2HahpeAKgH+tP8qgDsmu+Tg
	 nhjnOpcedURdnyjzdKvI+wEtzHGZDA9KakFQHzLt9m870yFcXBBxU1MMcJFrMfjtNk6KZ
	 S7vg07IbRukEm0zOvzQH315nCGoVqTuLKvnyKQ3HQPi17cgOQiL33hVJeqLBJcFQ6Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J5KoTsIp;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47029606A682
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 17:47:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47029606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J5KoTsIp
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so47048465e9.2
        for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 09:47:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798566464; x=1799171264; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6n+tePUPA2ARIkkecjHqPQfRc7CghCCjvR9lQOdYef0=;
        b=J5KoTsIpIPKU6uv9f7m6nQlTO0MsHJ2FTh3j5SKkG2Fmw3cHXkCctNCwkDHW+Vlq8H
         bE8vo19sOgC9Vebw68x7CknaDOlTkZbLD+wxeG6rWyjWar/O8C74UVrohQiIGSRtTKaj
         nJVvLYgOIOj2pyxBd2jcdOdYldNgcVy2P2PwIfhV20t8I8YZRZJNecUqQcRToYSmIuDc
         5u0lYhiGkdNhp8YGIqvKEiITYPX0OSnmnj2cH7L9yc8g4WMfCoFK5Uc2W/+mLa4oODVc
         7ZPgiTRYBXN9eypBSGgb0Lhi8Kt8eR7/2wQIt9iosBlMormaN6IJWkJjrbZ3s0XU8Xnk
         MsPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798566464; x=1799171264;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6n+tePUPA2ARIkkecjHqPQfRc7CghCCjvR9lQOdYef0=;
        b=FZAae+XlZFi8dt7UKNjkw35yCGwbKbelh8Y6oHSLv15JvP290MFnSMgMFFC6QRaS9u
         zUFHYtwBByVGmAbF2E4k1OkSlcjZjPvdeMf1Hs+cKzQFYhBLqHi++UiF/0LI9nDGnKH4
         BgA4khZ+YZQI6hOxB0REVv0uvtba59eje1SoGLFvGFKoT4R2+KpYblPXq8A+1ZAhww8N
         wr7awKh5jaA5xap8N1mBXlxq6OHWTGNdgFkNSApLfZQTLh51QEF7c0VHd+JNCF+PFJ+e
         vdGBnc0Q3aYuSGa+thZ9MCEVqW0AcRCNweph2sGG7tb3xvO+TzdUXl9IvQs+sy1B1yKh
         xXtA==
X-Forwarded-Encrypted: i=1; AL+hErHBuKuNaxEkB6EMmwbwFC3gBvN848fBhNsgtokGOW1SMQcAiJKcBpRCmgNfhxV9SiIfSYEqoM18K++tuDo0nQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGNLW6ZA7QwmN9neDIhGJIUpJqxO30Cfg/y+JxeyPZtHUaIj8U+
	TQqPNrSt8ykKW6utlINTWqWcPrfgDOdmIPwn0w0ayyqa7pofxX3c6yRS
X-Gm-Gg: AZFdTZfWhXlNuROZJOFkhXqQBq4xIqR3HQPqZ5x2J4J3tZCtmqZTV5w6rb3jpV4axnq
	HWZZcR4Q4nWKJi9Oil6beWJUkz7jrbjAH53oBkpOkgnLUTrvwtkDPe/Yk5hMYOZO6x6Cd8Ycn41
	3GMXpLkAQKBKhjbZHAK580WICeO1HglWqvduPQIYPCJ/DF6ZjDQIzy+9iF7VIXq/TnGE+5wTlSv
	GLlljMM7/ehtpU29asWEko0U9Pym5D5iQ8fQJD34T7E5eoaD5QAqC0m+KZxnqiGJn8sC0Co3wP0
	UJxEHbTDMkXP+xvk+rLcitVRJD7RvuGkRslbl/tDeQsWRP7wMXb7ebiDv6JO49bmRF7bUjmi/cd
	F/kJsWOqxU66+IEH2KvsfQ12eYBKXzkTw9EtVpMIdPZFJ4O4avACNlaHgDlHnZB9K9QcmvUwjDa
	mNHKAhRkfDdXxivX54rIfyDeJ9cs/GWnsylvNg94+clBzRSOWq7h/ItW+6yi1FvNGwi+ImPITPo
	z6mkwr/0Fi5BYF0kLnOvSgwSoFUx3QANO5chZ8+15zVWDux0DCNm8DfpVeQU+mDgd6zPyE5yOVN
	8M2CKpZoNcHe6ThYs+E4SYwnGtLOwGbmm54QrP/XgMT9ALPlLzeuEZctVaM8
X-Received: by 2002:a05:600c:64c8:b0:4bc:32b9:c413 with SMTP id 5b1f17b1804b1-4bdcf85bf2amr349745945e9.1.1798566464523;
        Tue, 29 Dec 2026 09:47:44 -0800 (PST)
Received: from [192.168.18.21] ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm495078125e9.0.2026.12.29.09.47.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:47:44 -0800 (PST)
Message-ID: <21547b5c-995c-491e-8a30-f2f204b0cbcc@gmail.com>
Date: Tue, 29 Dec 2026 20:47:41 +0300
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
To: Jiaming Fan <fan.jiaming@hotmail.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
 =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, kvm@vger.kernel.org,
 virtualization@lists.linux.dev, netdev@vger.kernel.org
References: <20261228140258.290752-1-omermetekaya0@gmail.com>
 <OS3PR01MB102518CC4E72478B7D38C38DCE722A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
Content-Language: en-US
From: =?UTF-8?Q?=C3=96mer_Mete_Kaya?= <omermetekaya0@gmail.com>
In-Reply-To: <OS3PR01MB102518CC4E72478B7D38C38DCE722A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/28/26 21:05, Jiaming Fan wrote:
>> vhost_net_busy_poll() disables and enables notifications on the paired
>> virtqueue without checking that it has a backend. The ring addresses are
>> only validated when a backend is set, so vhost can write to a ring that
>> is not in use or was never validated.
>>
>> Skip busy polling if the paired virtqueue has no backend.
> 
> Does this mean that when the paired queue has no backend, we also skip busy polling the current queue?
> 
> Is this an intentional trade-off? It could potentially increase latency for certain workloads.
> 
> Reviewed-by: Jiaming Fan <fan.jiaming@hotmail.com>

Not intentional. With only a TX backend, v1 stops polling the TX queue
aswell. v2 only leaves the paired virtqueue alone and keeps polling. I
did not carry your Reviewed-by over because the logic changed.

Thanks for the review!

v2:
https://lore.kernel.org/all/20261229174537.576145-1-omermetekaya0@gmail.com/

> 
>> Found by Sashiko. Reproduced in QEMU with a backend on
>> the TX queue only: used->flags of the idle RX ring is overwritten without
>> this patch and stays untouched with it.
>>
>> Fixes: 030881372460 ("vhost_net: basic polling support")
>> Signed-off-by: Ömer Mete Kaya <omermetekaya0@gmail.com>
>> ---
>>  drivers/vhost/net.c | 5 +++++
>>  1 file changed, 5 insertions(+)
>>
>> diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
>> index 2adfe3678f76..0be4981a344d 100644
>> --- a/drivers/vhost/net.c
>> +++ b/drivers/vhost/net.c
>> @@ -566,6 +566,11 @@ static void vhost_net_busy_poll(struct vhost_net *net,
>>  	if (!mutex_trylock(&vq->mutex))
>>  		return;
>>  
>> +	if (!vhost_vq_get_backend(vq)) {
>> +		mutex_unlock(&vq->mutex);
>> +		return;
>> +	}
>> +
>>  	vhost_disable_notify(&net->dev, vq);
>>  	sock = vhost_vq_get_backend(rvq);
>>  
>> -- 
>> 2.43.0
>>
>>

