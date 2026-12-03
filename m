Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=140.211.166.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796259048;
	b=lQ2hdoxyjFyZLByb0zvoBVWH8GKpG4wVNbkNVNmooYuOduOH7uPq3G88j3lVU3CnL8ch
	 GDREjmKB6Con9t7zqVv5euUBFP2Xx6eHNLa3VtpwWThXM11zKkoM1+yur3YGVQMzfuU38
	 dNoBaZCnVS1LUQeVQUbMSetTpZKQ9BaUrhMVC9hVVORDTmuwK5k/ut36nHS08WmOnd5yq
	 qYPBwYVLTJxy16tFc8U3KHrrGIXUyKFK0tGs0KveGt77YTt6dAFt1MtKLCjPygRDup/+I
	 n7pkTlLNpRaZjVuD6Hz/XrVowsNom5NLwtjuW6teQxgML/goBMPbOAqYT0QFoIeKGRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796259048;
	h=Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:MIME-Version:X-Mutt-Fcc:
	 X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Type:Content-Disposition;
	bh=3mhNUgxjAe7Esm704oYBRS4OaFnhCQ6tLUbU7QjqDPU=;
	b=fMBD2ClEmRzkRiZ7EV/8ffEOXtUj3X/dqCC2vaIB/Gx2WZ5R+SLCeknYjT3AcLpLGVZB
	 yZOMfdEqwe8lsdEeXOV5u7KewtjmEe43DKcPkl/LjNYOMu2xL1cTXdLibV4Res1g2+b1Q
	 9K1ZxVz9gtqD0aYNS/4lA6rSIlG7eEWQi8dPdahLDe6c6AN1FlYIPkTSvcLHdwyjfrxZs
	 T05aaPJ+NROwGAWu7bcrtcrXVUeKOrV+CxnSrIf8nzJ/uDsmuBQ6iAm48oZrydUExy37l
	 6YL9NkVgO05V0eGp5azWAuDK4M4NmQoPHquEvZBD9Y9sI+T6L0V8VmGpd7VkS2JdPyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f1YbFFMt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=140.211.166.138
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D15606A336
	for <virtualization@lists.linux-foundation.org>; Thu,  3 Dec 2026 00:50:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f1YbFFMt
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 76AD686CA6
	for <virtualization@lists.linux-foundation.org>; Thu,  3 Dec 2026 00:50:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
X-Spam-Flag: NO
X-Spam-Score: -1.073
X-Spam-Level:
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W6-92zh3Zw98 for <virtualization@lists.linux-foundation.org>;
 Thu,  3 Dec 2026 00:50:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A764886CED
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796259046;
	b=TN4H5PSvp7Ww5AMsJGgHRKJFA3RTOxNO7B+9k42mIjBjyy3bmkTptUaDpSHJP7BEjDQY
	 ri+/E1L6EOG1XxjGaiIGC8+xKNTrHI3jRQdCJ8TknYceWjs0crStra2VXT7uIpURN1UGV
	 8MqDWgM+tUpDezhhXFQZiLVR3oWJSPP30mjw0WUxiqWjOwWEkzOtExj7dBBB04f3/JO2f
	 XADOA2nwctc1Q2DxSQPPQIlHqjkJCyXliPeACyRELRQx31hmwXg32Q97oljYZETN8KefC
	 xTnm3v9L02kWHhF/OlcprPh02xYAD807Sd1xo4c7AYb/knbcEH2JAfsD2bpo36xepkA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796259046;
	h=Received-SPF:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:
	 X-Mutt-Fcc:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=3mhNUgxjAe7Esm704oYBRS4OaFnhCQ6tLUbU7QjqDPU=;
	b=hpYLEB52u8ipFbc6K3/OOrdPeBrRgFsa8tKkO0qLFLxq2J6ZOZqzDlI179TWbIKWebSs
	 FdzSudLoTYqdfKWHMpTWsWDirmKMasdnT0Xa4ydKeaUW5cgdC/sli3u7ryWdUkiHaDKIc
	 QTxMUnW6TpgLEeJzRTsA4Q2ObZmuJfekW/sxAVF4FGLHp+c8UFODTBSc6vVSqeikTAyxZ
	 451ZmOlHau+dSE04Cz17y4UQw8cOvJi5pMIYrA5LiIx2mG8XvwgjKdet6FE5YkDWb36tr
	 24hxilOiC793IDw2JJ+EH0mcZWOVRrBfih8B17SmAXrp/1g1OOBlOdvj23fxpz+6seA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f1YbFFMt;
	arc=none smtp.remote-ip=170.10.133.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.133.124; helo=us-smtp-delivery-124.mimecast.com; envelope-from=mst@redhat.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp1.osuosl.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=f1YbFFMt
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by smtp1.osuosl.org (Postfix) with ESMTPS id A764886CED
	for <virtualization@lists.linux-foundation.org>; Thu,  3 Dec 2026 00:50:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796259043;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=3mhNUgxjAe7Esm704oYBRS4OaFnhCQ6tLUbU7QjqDPU=;
	b=f1YbFFMtbfsL75kdp9b+gy4GvnfeIK1rUtsFHHez+bB8WXO6f+YTmvjzRjQhtGkek7rmJw
	wJpfRrgPGbCchY/mvnlun26mhPonbmEXc4PXQMjD6nzL/tVmghrCOmeH/g9ci7Khc4jCvW
	baGUUz0U5wVvG1wCAgBfePH6Ep4pZQc=
X-MC-Rep: binary re single
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-654-XQzTR-AwMG-q8nkdfLaSnA-1; Thu, 3 Dec 2026 00:50:41 +0000
X-MC-Unique: XQzTR-AwMG-q8nkdfLaSnA-1
X-Mimecast-MFC-AGG-ID: XQzTR-AwMG-q8nkdfLaSnA_1796259039
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bb6bbc025aso105417115e9.3
        for <virtualization@lists.linux-foundation.org>; Wed, 02 Dec 2026 16:50:40 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796259039; x=1796863839;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3mhNUgxjAe7Esm704oYBRS4OaFnhCQ6tLUbU7QjqDPU=;
        b=UrtJosQzrIBBizBbrIKw75p3+YK/yzN4NBgTBouXpQ4w2YYR9ayb62YQqu7pw3yCaK
         fNN8CbUtM6t0JqOA5BqyruyV2LEJDhmzEvUC370l8N88mNKNJni5b3ebSvHdJeANX7Qg
         THJWn4ktuTzM9yBdlVNvvJsT/ptBnw5cPhyugMtgKkLh3UpGf/oaZnexLzUSYlCzj7ca
         5vYkyfztu4HmDecDzQs0h6YwD2FhhZ8BScAul9A9fs38NjDVya5o7xBTSpaT/OcrmwVk
         cGk2CuPvCL3hv8ge3k7J681Vd4fODP3RcjHQ6HCuVumsl0MnB4q82S5GPVwcXiyhWHlY
         8g/A==
X-Forwarded-Encrypted: i=1; AL+hErGVRN/aIWdwAvphNkFv7R5SvE1t5ziPmPL8QKqKt3yyY9KO1nXPjU7Uv1LCmBTjVIEXKEFxf7J+Ext7s0V0Tg==@lists.linux-foundation.org
X-Gm-Message-State: APuU4Z/8EXEOvVaSyt21G5EMmymIoGRcl7PN7fTvKW25lof+ubLN23m0
	cLF2AqXY+QTQowchojGjK0Ue0hvGg/s4omAnVVNqtbYblDr/2c38qtaFx7UlfpK9/bwS+dw9ila
	IkjvMaejB1ye+72BSCNDuyz/ArbILW9/ZQVpEphAMXJ5Zx9RtQ0yeXdcl3eKDPgNqw6VHf/cxyV
	Wwe/zeKWg=
X-Gm-Gg: AZFdTZfWhQM7HnEasH1LV/W5g1eB86/ihcRRchvr+5xSoF9YV7/bqhjaDmzAno5xODM
	59tmDN91cbOYT53lClIxbyiTQTB9p2TMGT16y2ihNsqgLIUFCDtzioMD1chWpJKzWrYfNddhbie
	lWRAJYPlAEa4pWTvn4mepxreilepJ3fBGFddbTKZw9wBPdLRoAvVbsA2t5Tpgizzb44uAN6+IsU
	StImAFA86mhQZr8539tAm7CNRG1miMQpBgorV9YSJy7YwTUMbyxDTSWvrsXh+I2oQ3ZyLUpOtMF
	lp4dgGB534VXsEXAAU0gf1ryNhW7mrZqFFDHx2bFMA4DnE3F2mc2QqK4XSJ/IPkUQC6PiPF4zKz
	kcl1cVL2cGWf/nLIhmDZJRoMbMvjIM+wIvbJcvYSdGQ==
X-Received: by 2002:a05:600c:6749:b0:4bb:8508:7fb3 with SMTP id 5b1f17b1804b1-4bb8881c3b3mr756265795e9.11.1796259039121;
        Wed, 02 Dec 2026 16:50:39 -0800 (PST)
X-Received: by 2002:a05:600c:6749:b0:4bb:8508:7fb3 with SMTP id 5b1f17b1804b1-4bb8881c3b3mr756265525e9.11.1796259038581;
        Wed, 02 Dec 2026 16:50:38 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:153a:4c00:6468:7acf:febf:a046])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe008d0c8sm29315715e9.6.2026.12.02.16.50.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:50:37 -0800 (PST)
Date: Wed, 2 Dec 2026 19:50:35 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: kvm@vger.kernel.org, virtualization@lists.linux-foundation.org,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	bioloidgp@gmail.com, eperezma@redhat.com, fadouse@pm.me,
	jasowangio@gmail.com, minki@morningstarsec.dev, mst@redhat.com,
	stable@vger.kernel.org
Subject: [GIT PULL] vhost: bugfix
Message-ID: <20261202195035-mutt-send-email-mst@kernel.org>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Mutt-Fcc: =sent
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: tYkUHgO_Kh_sBqZPd-TfCUZ2qQlfYn7stVsL5yNhinY_1796259039
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The following changes since commit b31ad78b6fc87209556621f615020fc02390f005:

  virtio: Release the OF node when unregistering the device (2026-11-30 10:39:43 -0500)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/mst/vhost.git tags/for_linus

for you to fetch changes up to 700737df3b825a1b9d0724acfc62b177f1e723df:

  vhost: reject used ring batches larger than the ring (2026-12-02 19:48:05 -0500)

----------------------------------------------------------------
vhost: bugfix

Another high priority bugfix. Working on more.

Signed-off-by: Michael S. Tsirkin <mst@redhat.com>

----------------------------------------------------------------
Michael S. Tsirkin (2):
      Revert "vhost: split out-of-order used ring batches at every wrap"
      vhost: reject used ring batches larger than the ring

 drivers/vhost/vhost.c | 27 ++++++++++++++++++---------
 1 file changed, 18 insertions(+), 9 deletions(-)

