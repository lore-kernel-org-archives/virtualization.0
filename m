Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864522;
	b=JVE2rR7/1uawyOdlcnBxcPQ1cGJWg9ecCyn04uBwALeaLypUlwFNL67yCCWbKVw9ZTk9
	 3h285qZobG65KDUxEUOvg+J/TtweB/DaJdfvd9YRMGi0Rf7cM0pKubqdUOBA7kT+HniBL
	 hp2lBEtbDYBLcwQjpENthg/b1sYM6Xy5J9IX0jotS2+H2artHMJ5HfEYNWmJVOThxMdT2
	 Ud3hEFNXrfv4T/6lL0YZlEnuKBMP5N1+PqTVVrOAzttKi08rfZf9zXQWDEBoguRdCeRO1
	 e/nsqsEUci9Yr9UVLvl+6GhTH8nXJOUBPCV4ELr4axqM6QOaXjaHUH5XiLLbbGKPoDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=zQBrY0frJpL6aSLfxZoSftaREGWQ2ja4mjJjBE1Cw5I=;
	b=rn+NSjW+Owg0frOPG2oCwvnAkk2jOu7BUrfcEtwnySUBq81K2x+RdF45Nn8vJB1cKDyb
	 tu5mZKPKIAzU3yu4G2+GAccWBm8adTZYbbkg9Eu/zcig+o6Q6dldiV1DxcMShEdwMyAzu
	 kwLVLvKfeREfYxhFOKPL42avoE77JwddvWUbay4qHZFwbdgXN/ntS10nOg1m1ferjxubP
	 u79x22IWTG2cSRQBqiZTFqOynuAfAjLUX5biOucQzAi4wknU03sQuVTbXCxLDcFQr/U/s
	 M8yi4RjCiL7qEq26WXMwK9ywyYIKifOz40ERKmbEndMb+MtaU/EexbLhznvFWq5GNpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=CwQSIfL2;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D321606A33E
	for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 14:48:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D321606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=CwQSIfL2
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so37465905e9.2
        for <virtualization@lists.linux.dev>; Mon, 21 Dec 2026 06:48:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797864521; x=1798469321; darn=lists.linux.dev;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=zQBrY0frJpL6aSLfxZoSftaREGWQ2ja4mjJjBE1Cw5I=;
        b=CwQSIfL2SoM45RorWvV/xdWcmZZv344I3IGAp5XVlU68AW3ki3B+1pk3VXE9wTCuPs
         WojqYFp5PE8sSDyT3LJuGTh4+22PbWogu9y/Gs7S4mmDigzgS8m6suQ4+JzfUvnUQpCZ
         Grt/iBCI6AjEJ7CftGArTiKu+nqHGXZQjAHuU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864521; x=1798469321;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zQBrY0frJpL6aSLfxZoSftaREGWQ2ja4mjJjBE1Cw5I=;
        b=vP/ckEHhs4vTL8V6caysw1BamuEWY4uSDy904E2L85meFDAVHqHldKkA2lgf8+dW8q
         I9rlRZnWs2qgpXXVqeORsCpZE+gKDr7ITkgpMnlPIiHq7vSr6f2V969etvTWCLTpIG/w
         Ro3SlDB+puA6hp5vEmLkn8qUSHHS4mfEo0w6RTOff09tSI4ZVYBSjPwDO+R6803G/+W8
         KvLCbOWYu8WhPRs3RzjTnZrMmQW2H8T+PtNugAX4wn1dNb/8x3CmauuzoIOMLOfn6yUB
         BaRX2VfPR+Q/8/5ulVIs3ofaQD4TVULgOJ2GfnwzEMiXNAWBYHyxtB49m04WfHqRKmnE
         aYGw==
X-Forwarded-Encrypted: i=1; AL+hErEvG5StY6dXbCFlUEJUsQdc7qkvM9o64cqMYrBg5cLZQCeakSpn94tMMKF7kyBWz95AwbRZewkGxzWAYc5xeg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHd9T683K3isMLXDrM/u0HkDW3ayDSi1UnxpraK2fywdAs+edyv
	N50BbR2oUJZAFFzmXHlf2BPD7CF2CZ7l1IUAP0gEJ/4epHf2PCYu/WcZaAg5rrok8CQ=
X-Gm-Gg: AZFdTZff+5LDZCqTf1ScqfYvzB7I46KH693TQxuYjVCxEsXs1263M34lwF4EUNrX+vO
	I3B2QX7hV9uCaIUYdQtlyQ2l2L9t7NYbdHn3A9iinlTFH2b7I66HKsXi0LrdpRzeJzO1cU0j5Bo
	hditHFPQj5W0FPNUJU41d239+tqT459u2sJTvgNUdhAasRrXSrZGKV/TTgdXQeZjZFyQYxeI0BZ
	k9j7dWyrBcxIk+hbRPIHbT/sG6R85WkxoR6GnrdcMfqkOql4f+zJHhxZTS36gyTQw4fwoShux+9
	oKWS/et+4Hbyq5yBzUQQG43T+puwa3HlPxN+cFnJFGSiUnh3MN1PXRbl7oqWeAT5aKUs877VEBu
	OqkaOpZo/Zp27+xTZehnh3lZXQi2maO9eFnJLq+4b2QZ01QbU892Q6Dkoctfg/hKyhMKQRHzFgn
	PGYt8//R8Vz1P59GdzlhEIEB2CikJoYsf8OkCz0M1ms9ni5ERIUcTP4WV3OiBT0jod4hZQPjH9k
	mY1prsRdXEQPpxnLofDextr7jc5UTDEHsdO5SUq5oVaGHr9ti99jyO9vbn93PGfmmLhm+3O4yvt
	jSv1iVql7Db8HBFWpZeewywToOPA41Wnnefb9FvQ8pCk4EwzFKia4aDv9QQ9oSa3K3M0kOeciTI
	x3kZTriKLw6TS9VqVHpSt8MEyJXBskIdOs2vDdgRjR+FeeOhUsypPL8XK8G0aTI+CGgF+1vB16H
	2QweNDAftZVxLoD7Gf45r63hnJojuhQrmYolGZXH1j1WFx1qh6qyi76yciXRUQzx47kwce41lUm
	9pYfUODJi/v3UWWZfcK2pvU900n6Lk=
X-Received: by 2002:a05:600c:c171:b0:4bc:2bfe:978c with SMTP id 5b1f17b1804b1-4bdb258b2a6mr105881735e9.26.1797864520602;
        Mon, 21 Dec 2026 06:48:40 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm260144255e9.2.2026.12.21.06.48.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:48:39 -0800 (PST)
Date: Mon, 21 Dec 2026 14:48:37 +0000
From: Chris Down <chris@chrisdown.name>
To: Jiaming Fan <fan.jiaming@hotmail.com>
Cc: miklos@szeredi.hu, gmaglione@redhat.com, vgoyal@redhat.com,
	stefanha@redhat.com, eperezma@redhat.com,
	fuse-devel@lists.linux.dev, virtualization@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	liwang@kylinos.cn, kernel-team@meta.com
Subject: Re: [PATCH] virtiofs: don't allocate with __GFP_NOFAIL when reclaim
 sends a FORGET
Message-ID: <ayk8RbuDZdUL012q@chrisdown.name>
References: <1a943c2043cb8298f7394e2cec553f994bad8d70.1797414657.git.chris@chrisdown.name>
 <OS3PR01MB10251C872AA0E03BEE6F52BD2E75E2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
 <ayLhBzc-b5uZvNlj@chrisdown.name>
 <OS3PR01MB10251BE5282C15DAB7DB74745E75D2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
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
In-Reply-To: <OS3PR01MB10251BE5282C15DAB7DB74745E75D2@OS3PR01MB10251.jpnprd01.prod.outlook.com>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Jiaming,

Jiaming Fan writes:
>How about splitting this into two patches?
>
>Keep the minimal fix for stable backports, and then unify the two paths in a follow-up patch.

Sure, that sounds good to me. I'll do it that way in v2.

Thanks!

Chris
