Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797298292;
	b=mGay7RAm1o11VQTxvv/uu0n7HGKA7953G4/cGTDsMwExBwaDq+0TN3VQqZ55kLVjltLk
	 z7YGuSyB4+v0UwAFjgcaepwIeA2k7/541t1kcEPLmqStdhlcfrwNX8icjp8GPRO9sKs7C
	 w3YPgbDkFLEIdOvUoUySZwJYnJORbLFCrT0d6WyoAhcju7bw1Dj89Pg3tbqaCJWSLy5aH
	 cTXUKSzYvX5r9KTflVMo8o2y0w83bapKeOTz/BlSO5j1zYOWySKE3coRj1BwSwzmhRLEJ
	 S2rOGiNKTn/+9j7JQ6nS8AwaFuVljzRaVMPYas2+c73K/Nbgge6M1pByaG9i7NZG8Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797298292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ExBruX/LrCdHXvLCg6O9gyiLv9r5swxVnbVMeLqcoHo=;
	b=o+l5Z7RNgpiGid9McLvGzpkG6Mg5kx+eCTozcVYT9MHzvlBJpg3an/1vPFTdK0H0/K+s
	 2PDpaGnPYvdJseNZ75uWM10sDNNKvAONPp1T4LSdpjohIJpoturZlGUJfkR71K235ac95
	 oFljAgGT3X23qzZN7IiAIA5hra8IOTbJJ6pznEHVABXZWKuM88/VcHWoOAmIDnTYvvxnr
	 bRdEjf7srBvGohpMP1ylHucD6bm7spHdi3lG1ijEEXd17GyMwzkvpEwr+Pwz1RmRcYT6+
	 roKMWiIZeknIeknXV8vttoH0v4tsQTqYB8NurMIQjLU6+ZXvzC70diqAT/r+NMEYS5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JRMeIYRx;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8053606A31D
	for <virtualization@lists.linux.dev>; Tue, 15 Dec 2026 01:31:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8053606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JRMeIYRx
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33c10faf6easo25593eec.0
        for <virtualization@lists.linux.dev>; Mon, 14 Dec 2026 17:31:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797298291; x=1797903091; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ExBruX/LrCdHXvLCg6O9gyiLv9r5swxVnbVMeLqcoHo=;
        b=JRMeIYRxhm5e31Z8I1aCoatEqc9aCebejIZxcf7SuTBoaIHrX/dmJHJGqOPdVMlpu0
         FUgk96mN5iQ1xd5gJdv5NhgMiL6BQMBPxocS0ig1OdkFK5xLPI4VVMIHkUoBn3fJfGtD
         O5+jAPCSXhbTqBp0x1h6yn2cNdRlOSkXvW6+flgLA2ZujiK07P7RYcZUijvV+MsYq04G
         sZz3pxHZ6rO2KYLdzKrDl3xc4aFqZbCEIV5pW0V07TbP/G5L7PRCyoK1FQuSyoMROrs7
         nx4kzi1nkSeGQh7Tdl8MI6uW0PUXdTfUOqxtIc8OpafM82aYPiLuRAmZlBQZT9FTiqSn
         rKCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797298291; x=1797903091;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ExBruX/LrCdHXvLCg6O9gyiLv9r5swxVnbVMeLqcoHo=;
        b=J2RWGtRJsX+aseEQ2kR9HPyt+p9vdIK0N7zBh1gAedxSC27athagpJSDJnDZSI6JT5
         WitJ18Wuw9drFRP40+OZvcDIJGq03J2BHVamrfjVrC4xQRb9i20bqSBRtMzLykjVWHDM
         lK7x9f2fRJGzK8wF4Zn4Y/G/3ZmJkDLbkt6luEQQMGbjjLB3boC3Bcws/gaDvLCD4L7x
         S/AxeZMmWvcKN7TZTDKehpgQfXi1W99Rf5v7sMCLspo+S7OAjnPxWMJH6rLx0JEd3/xr
         A3KAok0CB04aB6vBFRB/yCloIrfGco5peu5yy416AF5uxBg7sWdQsc6Grr7Uie3xnjeC
         +nOQ==
X-Forwarded-Encrypted: i=1; AL+hErF9bQlQ+0hFErKiAwzHdKQd9vLbTh5gpBwCVOLLDJ+du+stGY5zt89q6e9lExgHcF49UJwpgzJIPAVb0ya1tA==@lists.linux.dev
X-Gm-Message-State: AB4q+uE3cDANW7pZrW4DRzAOY08eWJQ3vHrjzAvRsekBTMn2H1tmV9m2
	GcZbTkfpByOsLqsc7GhmHAcAxxzykM5qypzEwGK872HkoIL8uVVwCVhZ
X-Gm-Gg: AZFdTZfqxiz/IN4qEoIURLZCC2paHPa1r8LIvZxx8zdoIZ+ORPQvbXkDLyz5drbv1Hq
	NF6XhLTjuY15QeYai8oD5KG7A0dcorOBMHp/9tOdXUdKXTuuO/aWobrgySpsESmMPkEKENz1QGl
	KWEfgIZx2pI3p5gp7hqck5bLGKI/G2GLBly5vdT4nnkZMZkMdGglvISqboczp6pGD8J1bIsEr8X
	fEf+As1rIXM9t0n+Q1mvgQY50pGZUq0MAN6hEf8wLsutfbEy8H+ddz5QQDPohR/qDwf9BxYgmED
	QGWIZyCRnuFsqYX9mJ/tCD+CPaiAr6TtEP07wYp6YhgPjEmR1w/cDpDH3X0fN1Hsxmdi5XMNZIi
	m8mQcr564pP0oWktpM4isnMGhWYtuU/EcwW9fxyYEgJUNZQ0JTntdL4alAHNBeYnJv0a5GZ7bIq
	bkxYsua20y6HWWRAcI4lZL4gzp4uKZdFGhv4Z40DAMR3onog28THEtymmrjMwI1xNd7OhjG/9xf
	PpByLFOLBNXrRPNpoZrqI6ogfIuqUNl+bPloNHFEMZUbPZIP5fuA7TgBtjeYQqKb59mC83QB9Ap
	2SblKBik0qGEZvohEFrXP3TNoM+mziRc9zoee5fFW5kh6Lv5sIorQJhRAr74nwtyK/4INwyAd+8
	ukoYFNWzdg+Y82L/RP68UCjh9+ELf5IMcIFg=
X-Received: by 2002:a05:7300:f796:b0:38a:43c0:9a5a with SMTP id 5a478bee46e88-38a43c0b764mr147838eec.2.1797298290665;
        Mon, 14 Dec 2026 17:31:30 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7929sm852091eec.11.2026.12.14.17.31.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 17:31:30 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: airlied@redhat.com,
	kraxel@redhat.com,
	dmitry.osipenko@collabora.com,
	gurchetansingh@chromium.org,
	olvaffe@gmail.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	simona@ffwll.ch
Cc: dri-devel@lists.freedesktop.org,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/virtio: do not release fd 0 when execbuffer setup fails early
Date: Tue, 15 Dec 2026 10:31:15 +0900
Message-ID: <20261215013115.46587-1-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
In-Reply-To: <CAJ3pJaVq1i3XGAzQOgiR8dbUFv9sLqu5F5FcjgMHRuV7By2Grw@mail.gmail.com>
References: <CAJ3pJaVq1i3XGAzQOgiR8dbUFv9sLqu5F5FcjgMHRuV7By2Grw@mail.gmail.com>
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Dmitry, Gerd,

Gentle ping on this small fix. Please let me know if it looks fine,
or if you would like any changes.

Thanks,
Sanghyun
